using System;
using FitLearn.Data_Access_Layer;

namespace FitLearn.BLL
{
    public static class ExerciseBLL
    {
        private static readonly string[] Diffs = { "Beginner", "Intermediate", "Advanced" };
        public static void Validate(string name, string shortD, string detail, string diff, string target, string equip, string instr, string safety)
        {
            if (string.IsNullOrWhiteSpace(name) || name.Trim().Length < 3 || name.Trim().Length > 100) throw new ValidationException("Exercise name must be 3-100 characters.");
            if (string.IsNullOrWhiteSpace(shortD) || shortD.Trim().Length < 10 || shortD.Trim().Length > 300) throw new ValidationException("Short description must be 10-300 characters.");
            if (string.IsNullOrWhiteSpace(detail) || detail.Trim().Length < 20) throw new ValidationException("Detailed description must be at least 20 characters.");
            bool ok = false; foreach (string d in Diffs) if (d == diff) ok = true;
            if (!ok) throw new ValidationException("Please select a valid difficulty level.");
            if (string.IsNullOrWhiteSpace(target) || target.Trim().Length > 100) throw new ValidationException("Target area is required (max 100 characters).");
            if (string.IsNullOrWhiteSpace(instr) || instr.Trim().Length < 20) throw new ValidationException("Step-by-step instructions must be at least 20 characters.");
            if (string.IsNullOrWhiteSpace(safety) || safety.Trim().Length < 10) throw new ValidationException("Safety notes are required (at least 10 characters).");
            if ((equip ?? "").Length > 200) throw new ValidationException("Equipment text is too long.");
        }
    }

    public static class LessonBLL
    {
        public static void ValidateModule(string title, string desc)
        {
            if (string.IsNullOrWhiteSpace(title) || title.Trim().Length < 3 || title.Trim().Length > 150) throw new ValidationException("Module title must be 3-150 characters.");
            if (string.IsNullOrWhiteSpace(desc) || desc.Trim().Length < 20) throw new ValidationException("Module description must be at least 20 characters.");
        }
        public static void ValidateLesson(string title, string content, int minutes)
        {
            if (string.IsNullOrWhiteSpace(title) || title.Trim().Length < 3 || title.Trim().Length > 150) throw new ValidationException("Lesson title must be 3-150 characters.");
            if (string.IsNullOrWhiteSpace(content) || content.Trim().Length < 50) throw new ValidationException("Lesson content must be at least 50 characters.");
            if (minutes < 1 || minutes > 180) throw new ValidationException("Duration must be 1-180 minutes.");
        }
        public static void CompleteLesson(int userId, int lessonId)
        {
            var row = LearnDAL.LessonById(lessonId);
            if (row == null) throw new ValidationException("Lesson not found.");
            LearnDAL.MarkComplete(userId, lessonId);
            BadgeBLL.CheckAfterLesson(userId);
        }
    }

    public static class FeedbackBLL
    {
        public static void Submit(int? userId, string name, string email, string subject, string message)
        {
            if (string.IsNullOrWhiteSpace(name) || name.Trim().Length < 2) throw new ValidationException("Please enter your name.");
            if (string.IsNullOrWhiteSpace(email) || !email.Contains("@")) throw new ValidationException("Please enter a valid email.");
            if (string.IsNullOrWhiteSpace(subject) || subject.Trim().Length < 3) throw new ValidationException("Subject must be at least 3 characters.");
            if (string.IsNullOrWhiteSpace(message) || message.Trim().Length < 10 || message.Trim().Length > 2000) throw new ValidationException("Message must be 10-2000 characters.");
            FeedbackDAL.Add(userId, name.Trim(), email.Trim(), subject.Trim(), message.Trim());
        }
    }
}
