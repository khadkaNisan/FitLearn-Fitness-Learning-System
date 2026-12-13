using System;
using System.Collections.Generic;
using System.Data;
using FitLearn.Data_Access_Layer;

namespace FitLearn.BLL
{
    public class QuizResult
    {
        public int Score { get; set; }
        public int MaxScore { get; set; }
        public decimal Percent { get; set; }
        public bool Passed { get; set; }
        public List<string> NewBadges { get; set; }
    }

    public static class QuizBLL
    {
        public static QuizResult Grade(int quizId, int userId, Dictionary<int, List<int>> answers)
        {
            DataRow quiz = QuizDAL.QuizById(quizId);
            if (quiz == null || !(bool)quiz["IsPublished"]) throw new ValidationException("Quiz is not available.");
            DataTable questions = QuizDAL.Questions(quizId);
            if (questions.Rows.Count == 0) throw new ValidationException("This quiz has no questions yet.");
            int score = 0, max = 0;
            foreach (DataRow q in questions.Rows)
            {
                int qid = (int)q["QuestionID"];
                int marks = (int)q["Marks"];
                max += marks;
                DataTable opts = QuizDAL.Options(qid);
                var correct = new HashSet<int>();
                foreach (DataRow o in opts.Rows) if ((bool)o["IsCorrect"]) correct.Add((int)o["OptionID"]);
                List<int> given;
                if (!answers.TryGetValue(qid, out given)) given = new List<int>();
                var g = new HashSet<int>(given);
                if (g.SetEquals(correct)) score += marks;
            }
            decimal percent = max == 0 ? 0 : Math.Round((decimal)score * 100 / max, 1);
            int passing = (int)quiz["PassingScorePercent"];
            bool passed = percent >= passing;
            QuizDAL.AttemptAdd(quizId, userId, score, max, percent, passed);
            var badges = BadgeBLL.CheckAfterQuiz(userId, percent);
            return new QuizResult { Score = score, MaxScore = max, Percent = percent, Passed = passed, NewBadges = badges };
        }

        public static void ValidateQuiz(string title, int passing)
        {
            if (string.IsNullOrWhiteSpace(title) || title.Trim().Length < 3) throw new ValidationException("Quiz title must be at least 3 characters.");
            if (passing < 0 || passing > 100) throw new ValidationException("Passing score must be 0-100.");
        }
        public static void ValidateQuestion(string text, int marks)
        {
            if (string.IsNullOrWhiteSpace(text) || text.Trim().Length < 5) throw new ValidationException("Question text must be at least 5 characters.");
            if (marks < 1 || marks > 10) throw new ValidationException("Marks must be 1-10.");
        }
    }

    public static class PlanBLL
    {
        public static void Validate(string name, int days, int dur)
        {
            if (string.IsNullOrWhiteSpace(name) || name.Trim().Length < 3 || name.Trim().Length > 100) throw new ValidationException("Plan name must be 3-100 characters.");
            if (days < 1 || days > 7) throw new ValidationException("Days per week must be 1-7.");
            if (dur < 5 || dur > 300) throw new ValidationException("Estimated duration must be 5-300 minutes.");
        }
        public static void Owns(int userId, int planId)
        {
            DataRow r = PlanDAL.ById(planId);
            if (r == null) throw new ValidationException("Workout plan not found.");
            if ((int)r["UserID"] != userId) throw new ValidationException("You do not have access to that workout plan.");
        }
        public static void ValidateItem(int? sets, int? reps, int? durS, int? rest)
        {
            if (sets.HasValue && (sets < 1 || sets > 20)) throw new ValidationException("Sets must be 1-20.");
            if (reps.HasValue && (reps < 1 || reps > 200)) throw new ValidationException("Repetitions must be 1-200.");
            if (durS.HasValue && (durS < 5 || durS > 3600)) throw new ValidationException("Duration must be 5-3600 seconds.");
            if (rest.HasValue && (rest < 0 || rest > 900)) throw new ValidationException("Rest must be 0-900 seconds.");
        }
    }

    public static class LogBLL
    {
        public static void Validate(DateTime date, int mins, int? cals, string notes)
        {
            if (date.Date > DateTime.UtcNow.Date.AddDays(1)) throw new ValidationException("Workout date cannot be in the future.");
            if (date.Date < DateTime.UtcNow.Date.AddYears(-2)) throw new ValidationException("Workout date is too far in the past.");
            if (mins < 1 || mins > 600) throw new ValidationException("Duration must be 1-600 minutes.");
            if (cals.HasValue && (cals < 0 || cals > 5000)) throw new ValidationException("Calories must be 0-5000.");
            if ((notes ?? "").Length > 1000) throw new ValidationException("Notes must be under 1000 characters.");
        }
    }

    public static class BadgeBLL
    {
        public static List<string> CheckAfterLesson(int userId)
        {
            var earned = new List<string>();
            int completed = LearnDAL.CompletedCount(userId);
            if (completed >= 1) Award(userId, "FIRST_LESSON", earned);
            if (completed >= 10) Award(userId, "LEARNING_10", earned);
            int moduleDone = System.Convert.ToInt32(DbHelperAlias("SELECT COUNT(*) FROM LearningModules m WHERE m.IsPublished=1 AND NOT EXISTS(SELECT 1 FROM Lessons l LEFT JOIN LessonProgress lp ON lp.LessonID=l.LessonID AND lp.UserID=@u WHERE l.ModuleID=m.ModuleID AND lp.ProgressID IS NULL)", userId));
            if (moduleDone >= 1) Award(userId, "MODULE_DONE", earned);
            return earned;
        }
        public static List<string> CheckAfterQuiz(int userId, decimal percent)
        {
            var earned = new List<string>();
            Award(userId, "FIRST_QUIZ", earned);
            if (percent >= 90) Award(userId, "QUIZ_MASTER", earned);
            return earned;
        }
        public static List<string> CheckAfterPlan(int userId)
        {
            var earned = new List<string>();
            Award(userId, "PLAN_BUILDER", earned);
            return earned;
        }
        public static List<string> CheckAfterLog(int userId)
        {
            var earned = new List<string>();
            int c = System.Convert.ToInt32(Data_Access_Layer.DbHelper.Scalar("SELECT COUNT(*) FROM ProgressLogs WHERE UserID=@u", Data_Access_Layer.DbHelper.Param("@u", userId)));
            if (c >= 1) Award(userId, "FIRST_WORKOUT", earned);
            if (c >= 5) Award(userId, "CONSISTENT_5", earned);
            if (c >= 20) Award(userId, "MILESTONE_20", earned);
            int lessons = LearnDAL.CompletedCount(userId);
            if (lessons >= 5 && c >= 5) Award(userId, "JOURNEY", earned);
            return earned;
        }
        private static void Award(int userId, string code, List<string> earned)
        {
            int id = BadgeDAL.ByCode(code);
            if (id > 0 && !BadgeDAL.Has(userId, id)) { BadgeDAL.Award(userId, id); DataRow b = BadgeDAL.ById(id); if (b != null) earned.Add(Convert.ToString(b["BadgeName"])); }
        }
        private static object DbHelperAlias(string sql, int userId)
        {
            return Data_Access_Layer.DbHelper.Scalar(sql, Data_Access_Layer.DbHelper.Param("@u", userId));
        }
    }
}
