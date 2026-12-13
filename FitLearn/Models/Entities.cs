using System;

namespace FitLearn.Models
{
    public class Role { public int RoleID { get; set; } public string RoleName { get; set; } }
    public class User
    {
        public int UserID { get; set; }
        public int RoleID { get; set; }
        public string RoleName { get; set; }
        public string FullName { get; set; }
        public string Email { get; set; }
        public string PasswordHash { get; set; }
        public string Phone { get; set; }
        public bool IsActive { get; set; }
        public int FailedLoginAttempts { get; set; }
        public DateTime? LockoutEndUtc { get; set; }
        public DateTime CreatedAt { get; set; }
    }
    public class UserProfile
    {
        public int ProfileID { get; set; }
        public int UserID { get; set; }
        public string AgeRange { get; set; }
        public decimal? WeightKg { get; set; }
        public decimal? HeightCm { get; set; }
        public string FitnessGoal { get; set; }
        public string FitnessLevel { get; set; }
        public DateTime CreatedAt { get; set; }
        public DateTime UpdatedAt { get; set; }
    }
    public class Category { public int CategoryID { get; set; } public string CategoryName { get; set; } public string Description { get; set; } public bool IsActive { get; set; } }
    public class Exercise
    {
        public int ExerciseID { get; set; } public int CategoryID { get; set; } public string CategoryName { get; set; }
        public string ExerciseName { get; set; } public string ShortDescription { get; set; } public string DetailedDescription { get; set; }
        public string DifficultyLevel { get; set; } public string TargetArea { get; set; } public string Equipment { get; set; }
        public string Instructions { get; set; } public string SafetyNotes { get; set; } public string VideoUrl { get; set; }
        public string ImagePath { get; set; } public bool IsPublished { get; set; }
        public DateTime CreatedAt { get; set; } public DateTime UpdatedAt { get; set; }
    }
    public class LearningModule
    {
        public int ModuleID { get; set; } public string Title { get; set; } public string Description { get; set; }
        public string DifficultyLevel { get; set; } public int SortOrder { get; set; } public bool IsPublished { get; set; }
        public int LessonCount { get; set; } public int TotalMinutes { get; set; } public int CompletedLessons { get; set; }
    }
    public class Lesson
    {
        public int LessonID { get; set; } public int ModuleID { get; set; } public string ModuleTitle { get; set; }
        public string Title { get; set; } public string Content { get; set; } public string VideoUrl { get; set; }
        public int SortOrder { get; set; } public int DurationMinutes { get; set; } public string ResourcePath { get; set; } public bool IsPublished { get; set; }
        public bool IsCompleted { get; set; }
    }
    public class Quiz { public int QuizID { get; set; } public int ModuleID { get; set; } public string ModuleTitle { get; set; } public string Title { get; set; } public string Description { get; set; } public int PassingScorePercent { get; set; } public bool IsPublished { get; set; } public int QuestionCount { get; set; } }
    public class Question { public int QuestionID { get; set; } public int QuizID { get; set; } public string QuestionText { get; set; } public string QuestionType { get; set; } public int Marks { get; set; } public int SortOrder { get; set; } }
    public class QuestionOption { public int OptionID { get; set; } public int QuestionID { get; set; } public string OptionText { get; set; } public bool IsCorrect { get; set; } public int SortOrder { get; set; } }
    public class QuizAttempt { public int AttemptID { get; set; } public int QuizID { get; set; } public string QuizTitle { get; set; } public int UserID { get; set; } public int Score { get; set; } public int MaxScore { get; set; } public decimal Percent { get; set; } public bool Passed { get; set; } public DateTime AttemptedAt { get; set; } }
    public class WorkoutPlan
    {
        public int WorkoutPlanID { get; set; } public int UserID { get; set; } public string PlanName { get; set; }
        public string Description { get; set; } public string Goal { get; set; } public string FitnessLevel { get; set; }
        public int DaysPerWeek { get; set; } public int EstimatedDurationMinutes { get; set; } public bool IsActive { get; set; }
        public DateTime CreatedAt { get; set; } public DateTime UpdatedAt { get; set; } public int ExerciseCount { get; set; }
    }
    public class PlanExercise
    {
        public int PlanExerciseID { get; set; } public int WorkoutPlanID { get; set; } public int ExerciseID { get; set; }
        public string ExerciseName { get; set; } public int SortOrder { get; set; } public int? Sets { get; set; }
        public int? Repetitions { get; set; } public int? DurationSeconds { get; set; } public int? RestSeconds { get; set; } public string Notes { get; set; }
    }
    public class ProgressLog
    {
        public int ProgressLogID { get; set; } public int UserID { get; set; } public int? WorkoutPlanID { get; set; }
        public string PlanName { get; set; } public DateTime WorkoutDate { get; set; } public int DurationMinutes { get; set; }
        public int? CaloriesBurned { get; set; } public string Notes { get; set; } public DateTime CreatedAt { get; set; }
    }
    public class Badge { public int BadgeID { get; set; } public string BadgeName { get; set; } public string Description { get; set; } public string IconClass { get; set; } public string Criteria { get; set; } public bool IsActive { get; set; } public DateTime? EarnedAt { get; set; } }
    public class Feedback { public int FeedbackID { get; set; } public int? UserID { get; set; } public string Name { get; set; } public string Email { get; set; } public string Subject { get; set; } public string Message { get; set; } public bool IsRead { get; set; } public DateTime CreatedAt { get; set; } }
    public class DashboardStats
    {
        public int TotalUsers { get; set; } public int ActiveMembers { get; set; } public int AdminCount { get; set; }
        public int ExerciseCount { get; set; } public int CategoryCount { get; set; } public int ModuleCount { get; set; }
        public int LessonCount { get; set; } public int QuizCount { get; set; } public int PlanCount { get; set; } public int LogCount { get; set; }
    }
    public class MemberStats
    {
        public int LessonsCompleted { get; set; } public int TotalLessons { get; set; } public int LearningPercent { get; set; }
        public int WorkoutCount { get; set; } public int TotalMinutes { get; set; } public int TotalCalories { get; set; }
        public double QuizAverage { get; set; } public int QuizAttempts { get; set; } public int BadgeCount { get; set; } public int ActivePlans { get; set; }
    }
}
