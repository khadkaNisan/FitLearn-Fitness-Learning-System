/* FitLearn development/demo database. Drops and recreates FitLearnDB. */
IF DB_ID('FitLearnDB') IS NOT NULL
BEGIN
  ALTER DATABASE FitLearnDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
  DROP DATABASE FitLearnDB;
END
GO
CREATE DATABASE FitLearnDB;
GO
USE FitLearnDB;
GO

CREATE TABLE Roles(
  RoleID INT IDENTITY(1,1) PRIMARY KEY,
  RoleName NVARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE Users(
  UserID INT IDENTITY(1,1) PRIMARY KEY,
  RoleID INT NOT NULL REFERENCES Roles(RoleID),
  FullName NVARCHAR(100) NOT NULL,
  Email NVARCHAR(256) NOT NULL UNIQUE,
  PasswordHash NVARCHAR(500) NOT NULL,
  Phone NVARCHAR(30) NULL,
  IsActive BIT NOT NULL DEFAULT 1,
  FailedLoginAttempts INT NOT NULL DEFAULT 0,
  LockoutEndUtc DATETIME2 NULL,
  CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE()
);
CREATE INDEX IX_Users_Email ON Users(Email);
CREATE TABLE UserProfiles(
  ProfileID INT IDENTITY(1,1) PRIMARY KEY,
  UserID INT NOT NULL UNIQUE REFERENCES Users(UserID) ON DELETE CASCADE,
  AgeRange NVARCHAR(20) NOT NULL DEFAULT '18-29',
  WeightKg DECIMAL(5,2) NULL CHECK(WeightKg IS NULL OR (WeightKg>=25 AND WeightKg<=350)),
  HeightCm DECIMAL(5,2) NULL CHECK(HeightCm IS NULL OR (HeightCm>=100 AND HeightCm<=250)),
  FitnessGoal NVARCHAR(50) NOT NULL DEFAULT 'General Fitness',
  FitnessLevel NVARCHAR(20) NOT NULL DEFAULT 'Beginner' CHECK(FitnessLevel IN ('Beginner','Intermediate','Advanced')),
  CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
  UpdatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE()
);
CREATE TABLE Categories(
  CategoryID INT IDENTITY(1,1) PRIMARY KEY,
  CategoryName NVARCHAR(60) NOT NULL UNIQUE,
  Description NVARCHAR(500) NULL,
  IsActive BIT NOT NULL DEFAULT 1
);
CREATE TABLE Exercises(
  ExerciseID INT IDENTITY(1,1) PRIMARY KEY,
  CategoryID INT NOT NULL REFERENCES Categories(CategoryID),
  ExerciseName NVARCHAR(100) NOT NULL,
  ShortDescription NVARCHAR(300) NOT NULL,
  DetailedDescription NVARCHAR(MAX) NOT NULL,
  DifficultyLevel NVARCHAR(20) NOT NULL CHECK(DifficultyLevel IN ('Beginner','Intermediate','Advanced')),
  TargetArea NVARCHAR(100) NOT NULL,
  Equipment NVARCHAR(200) NOT NULL DEFAULT 'None',
  Instructions NVARCHAR(MAX) NOT NULL,
  SafetyNotes NVARCHAR(MAX) NOT NULL,
  VideoUrl NVARCHAR(500) NULL,
  ImagePath NVARCHAR(500) NULL,
  IsPublished BIT NOT NULL DEFAULT 1,
  CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
  UpdatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE()
);
CREATE INDEX IX_Exercises_Cat ON Exercises(CategoryID);
CREATE TABLE LearningModules(
  ModuleID INT IDENTITY(1,1) PRIMARY KEY,
  Title NVARCHAR(150) NOT NULL,
  Description NVARCHAR(MAX) NOT NULL,
  DifficultyLevel NVARCHAR(20) NOT NULL DEFAULT 'Beginner',
  SortOrder INT NOT NULL DEFAULT 0,
  IsPublished BIT NOT NULL DEFAULT 1
);
CREATE TABLE Lessons(
  LessonID INT IDENTITY(1,1) PRIMARY KEY,
  ModuleID INT NOT NULL REFERENCES LearningModules(ModuleID) ON DELETE CASCADE,
  Title NVARCHAR(150) NOT NULL,
  Content NVARCHAR(MAX) NOT NULL,
  VideoUrl NVARCHAR(500) NULL,
  SortOrder INT NOT NULL DEFAULT 0,
  DurationMinutes INT NOT NULL DEFAULT 10 CHECK(DurationMinutes BETWEEN 1 AND 180),
  ResourcePath NVARCHAR(500) NULL,
  IsPublished BIT NOT NULL DEFAULT 1
);
CREATE INDEX IX_Lessons_Module ON Lessons(ModuleID);
CREATE TABLE LessonProgress(
  ProgressID INT IDENTITY(1,1) PRIMARY KEY,
  UserID INT NOT NULL REFERENCES Users(UserID) ON DELETE CASCADE,
  LessonID INT NOT NULL REFERENCES Lessons(LessonID) ON DELETE CASCADE,
  CompletedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
  CONSTRAINT UQ_LessonProgress UNIQUE(UserID,LessonID)
);
CREATE TABLE Quizzes(
  QuizID INT IDENTITY(1,1) PRIMARY KEY,
  ModuleID INT NULL REFERENCES LearningModules(ModuleID) ON DELETE SET NULL,
  Title NVARCHAR(150) NOT NULL,
  Description NVARCHAR(1000) NOT NULL DEFAULT '',
  PassingScorePercent INT NOT NULL DEFAULT 70 CHECK(PassingScorePercent BETWEEN 0 AND 100),
  IsPublished BIT NOT NULL DEFAULT 1
);
CREATE TABLE Questions(
  QuestionID INT IDENTITY(1,1) PRIMARY KEY,
  QuizID INT NOT NULL REFERENCES Quizzes(QuizID) ON DELETE CASCADE,
  QuestionText NVARCHAR(1000) NOT NULL,
  QuestionType NVARCHAR(20) NOT NULL DEFAULT 'SingleChoice' CHECK(QuestionType IN ('SingleChoice','MultipleChoice','TrueFalse')),
  Marks INT NOT NULL DEFAULT 1 CHECK(Marks BETWEEN 1 AND 10),
  SortOrder INT NOT NULL DEFAULT 0
);
CREATE TABLE QuestionOptions(
  OptionID INT IDENTITY(1,1) PRIMARY KEY,
  QuestionID INT NOT NULL REFERENCES Questions(QuestionID) ON DELETE CASCADE,
  OptionText NVARCHAR(500) NOT NULL,
  IsCorrect BIT NOT NULL DEFAULT 0,
  SortOrder INT NOT NULL DEFAULT 0
);
CREATE TABLE QuizAttempts(
  AttemptID INT IDENTITY(1,1) PRIMARY KEY,
  QuizID INT NOT NULL REFERENCES Quizzes(QuizID) ON DELETE CASCADE,
  UserID INT NOT NULL REFERENCES Users(UserID) ON DELETE CASCADE,
  Score INT NOT NULL,
  MaxScore INT NOT NULL,
  [Percent] DECIMAL(5,1) NOT NULL,
  Passed BIT NOT NULL,
  AttemptedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE()
);
CREATE INDEX IX_Attempts_User ON QuizAttempts(UserID);
CREATE TABLE WorkoutPlans(
  WorkoutPlanID INT IDENTITY(1,1) PRIMARY KEY,
  UserID INT NOT NULL REFERENCES Users(UserID) ON DELETE CASCADE,
  PlanName NVARCHAR(100) NOT NULL,
  Description NVARCHAR(1000) NULL,
  Goal NVARCHAR(50) NOT NULL DEFAULT 'General Fitness',
  FitnessLevel NVARCHAR(20) NOT NULL DEFAULT 'Beginner',
  DaysPerWeek INT NOT NULL DEFAULT 3 CHECK(DaysPerWeek BETWEEN 1 AND 7),
  EstimatedDurationMinutes INT NOT NULL DEFAULT 30 CHECK(EstimatedDurationMinutes BETWEEN 5 AND 300),
  IsActive BIT NOT NULL DEFAULT 1,
  CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
  UpdatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE()
);
CREATE TABLE PlanExercises(
  PlanExerciseID INT IDENTITY(1,1) PRIMARY KEY,
  WorkoutPlanID INT NOT NULL REFERENCES WorkoutPlans(WorkoutPlanID) ON DELETE CASCADE,
  ExerciseID INT NOT NULL REFERENCES Exercises(ExerciseID),
  SortOrder INT NOT NULL DEFAULT 0,
  Sets INT NULL CHECK(Sets IS NULL OR (Sets BETWEEN 1 AND 20)),
  Repetitions INT NULL CHECK(Repetitions IS NULL OR (Repetitions BETWEEN 1 AND 200)),
  DurationSeconds INT NULL,
  RestSeconds INT NULL,
  Notes NVARCHAR(500) NULL
);
CREATE TABLE ProgressLogs(
  ProgressLogID INT IDENTITY(1,1) PRIMARY KEY,
  UserID INT NOT NULL REFERENCES Users(UserID),
  WorkoutPlanID INT NULL REFERENCES WorkoutPlans(WorkoutPlanID) ON DELETE SET NULL,
  WorkoutDate DATE NOT NULL,
  DurationMinutes INT NOT NULL CHECK(DurationMinutes BETWEEN 1 AND 600),
  CaloriesBurned INT NULL CHECK(CaloriesBurned IS NULL OR (CaloriesBurned BETWEEN 0 AND 5000)),
  Notes NVARCHAR(1000) NULL,
  CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE()
);
CREATE INDEX IX_Logs_User ON ProgressLogs(UserID, WorkoutDate);
CREATE TABLE Badges(
  BadgeID INT IDENTITY(1,1) PRIMARY KEY,
  BadgeName NVARCHAR(100) NOT NULL UNIQUE,
  Description NVARCHAR(500) NOT NULL,
  IconClass NVARCHAR(50) NOT NULL DEFAULT 'trophy',
  Criteria NVARCHAR(50) NOT NULL DEFAULT '',
  IsActive BIT NOT NULL DEFAULT 1
);
CREATE TABLE UserBadges(
  UserBadgeID INT IDENTITY(1,1) PRIMARY KEY,
  UserID INT NOT NULL REFERENCES Users(UserID) ON DELETE CASCADE,
  BadgeID INT NOT NULL REFERENCES Badges(BadgeID) ON DELETE CASCADE,
  EarnedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
  CONSTRAINT UQ_UserBadge UNIQUE(UserID,BadgeID)
);
CREATE TABLE Feedback(
  FeedbackID INT IDENTITY(1,1) PRIMARY KEY,
  UserID INT NULL REFERENCES Users(UserID) ON DELETE SET NULL,
  Name NVARCHAR(100) NOT NULL,
  Email NVARCHAR(256) NOT NULL,
  Subject NVARCHAR(200) NOT NULL,
  Message NVARCHAR(2000) NOT NULL,
  IsRead BIT NOT NULL DEFAULT 0,
  CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE()
);
GO
INSERT INTO Roles(RoleName) VALUES('Admin'),('Member');
GO
USE FitLearnDB;
GO
INSERT INTO Users(RoleID,FullName,Email,PasswordHash,Phone,IsActive,FailedLoginAttempts,CreatedAt) VALUES
(1,'Site Administrator','admin@fitlearn.local','10000.GRmrpVdkbRFSVrWhrk8paw==.8twiusvemtLkfz5pGd5pX2GvOd+RtvMgLV8764wrbLs=','+10000000001',1,0,GETUTCDATE()),
(2,'Ram Karki','member1@fitlearn.local','10000.v9/V+9gI7/YD2VPNHmvwfg==.mi3N82FdslopSHfGsWJ4TLiyZDHpK823p9Zo9tsg4/I=','+10000000002',1,0,GETUTCDATE()),
(2,'Roshan Baral','member2@fitlearn.local','10000.gV3O4T100Aezjou0OeNUSw==.YGL5C0ih4iOjmcdgiEMqEbP2qhYrm1W7awf7Zk+YWO0=','+10000000003',1,0,GETUTCDATE()),
(2,'Priya Thapa','member3@fitlearn.local','10000.pe97dAl4C4fhk5yI1feqIA==.5fqFj+sqN5BQzcjccasaeZS0IiBbiNOJVm9N5wfSgHI=','+10000000004',1,0,GETUTCDATE()),
(2,'Sujan Adhikari','member4@fitlearn.local','10000.NosnF7JaOrSEHJBIPswkWA==.FAIKOYUDdB0gs+KIADuzPNaSVQXoIeyZg3HF5no6ARo=','+10000000005',1,0,GETUTCDATE()),
(2,'Anisha Shrestha','member5@fitlearn.local','10000.DY46rVqd4L1kVjjeJ/ArlA==.TnxZGPLKAmW2dWSda1oedy8MgCUP7JeYqQumdWBEzRs=','+10000000006',1,0,GETUTCDATE());
GO
INSERT INTO UserProfiles(UserID,AgeRange,WeightKg,HeightCm,FitnessGoal,FitnessLevel,CreatedAt,UpdatedAt) VALUES
(1,'30-44',78,180,'General Fitness','Intermediate',GETUTCDATE(),GETUTCDATE()),
(2,'18-29',68,172,'General Fitness','Beginner',GETUTCDATE(),GETUTCDATE()),
(3,'30-44',85,182,'Strength','Intermediate',GETUTCDATE(),GETUTCDATE()),
(4,'18-29',60,165,'Flexibility','Beginner',GETUTCDATE(),GETUTCDATE()),
(5,'30-44',74,178,'Endurance','Intermediate',GETUTCDATE(),GETUTCDATE()),
(6,'Under 18',62,170,'Healthy Lifestyle','Beginner',GETUTCDATE(),GETUTCDATE());
GO
INSERT INTO Categories(CategoryName,Description,IsActive) VALUES
('Strength','Bodyweight and resistance exercises that build muscular strength.',1),
('Cardio','Rhythmic movements that raise the heart rate and build endurance.',1),
('Mobility','Joint-friendly movements that improve range of motion.',1),
('Flexibility','Sustained stretches that improve suppleness and posture.',1),
('Core','Exercises that strengthen the trunk, abdominals and back.',1),
('Full Body','Compound movements that combine upper, lower and core effort.',1);
GO
INSERT INTO Badges(BadgeName,Description,IconClass,Criteria,IsActive) VALUES
('First Steps','Complete your first lesson.','flag','FIRST_LESSON',1),
('Knowledge Starter','Complete your first quiz.','book','FIRST_QUIZ',1),
('Quiz Master','Score 90% or more on any quiz.','star','QUIZ_MASTER',1),
('Plan Builder','Create your first workout plan.','clipboard','PLAN_BUILDER',1),
('First Workout','Log your first workout.','bolt','FIRST_WORKOUT',1),
('Consistency','Log 5 workouts.','calendar','CONSISTENT_5',1),
('Module Finisher','Complete every lesson in a module.','medal','MODULE_DONE',1),
('Learning Journey','Complete 10 lessons.','journey','LEARNING_10',1),
('FitLearn Milestone','Log 20 workouts.','trophy','MILESTONE_20',1),
('Balanced Achiever','Complete 5 lessons and log 5 workouts.','scale','JOURNEY',1);
GO
USE FitLearnDB;
GO
/* 32 curated exercises. CatIDs: 1 Strength,2 Cardio,3 Mobility,4 Flexibility,5 Core,6 Full Body */
INSERT INTO Exercises(CategoryID,ExerciseName,ShortDescription,DetailedDescription,DifficultyLevel,TargetArea,Equipment,Instructions,SafetyNotes,VideoUrl,ImagePath,IsPublished,CreatedAt,UpdatedAt) VALUES
(1,'Bodyweight Squat','Foundational lower-body strength move.','The bodyweight squat builds leg and glute strength while teaching upright posture and hip control. It is the base for many strength progressions.','Beginner','Legs and Glutes','None','1. Stand with feet shoulder-width apart, toes slightly out.
2. Push hips back and bend knees, keeping chest lifted.
3. Lower until thighs are near parallel, knees tracking over toes.
4. Drive through heels to stand. Repeat 8-12 times.','Keep knees aligned with toes; stop if you feel knee pain. Warm up first.','https://www.youtube.com/results?search_query=bodyweight+squat+tutorial','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(1,'Push-Up','Classic upper-body pressing exercise.','Push-ups strengthen the chest, shoulders and triceps while demanding a rigid trunk. Beginners can elevate the hands.','Beginner','Chest and Arms','None','1. Start in a plank with hands under shoulders.
2. Brace the core and lower the chest toward the floor.
3. Keep elbows at 45 degrees.
4. Press back up without sagging the hips. Repeat 5-12 times.','Avoid flared elbows or sagging lower back. Use an elevated surface if needed.','https://www.youtube.com/results?search_query=push+up+proper+form','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(1,'Glute Bridge','Glute activation and hip strength.','Glute bridges teach hip extension, supporting posture and running mechanics. Suitable for most beginners.','Beginner','Glutes','Exercise mat (optional)','1. Lie on your back, knees bent, feet flat.
2. Press heels down and lift hips until knees-hips-shoulders align.
3. Squeeze glutes for 2 seconds.
4. Lower slowly. Repeat 10-15 times.','Avoid overarching the lower back. Keep movements slow and controlled.','https://www.youtube.com/results?search_query=glute+bridge+tutorial','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(1,'Reverse Lunge','Knee-friendly single-leg strength.','Reverse lunges develop balance and leg strength with less forward knee stress than walking lunges.','Beginner','Legs','None','1. Stand tall, hands on hips.
2. Step one foot back and bend both knees to 90 degrees.
3. Keep the front knee over the ankle.
4. Push through the front heel to return. Alternate sides.','Keep the torso upright; use a wall for balance if needed.','https://www.youtube.com/results?search_query=reverse+lunge+tutorial','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(1,'Split Squat','Stationary lunge for leg strength.','Split squats isolate each leg, revealing and correcting side-to-side differences.','Intermediate','Legs','None','1. Take a staggered stance.
2. Lower straight down until both knees are near 90 degrees.
3. Keep the torso tall.
4. Drive up through the front foot. Do 6-10 per side.','Do not let the front knee collapse inward. Reduce range if balance is poor.','https://www.youtube.com/results?search_query=split+squat+tutorial','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(1,'Wall Sit','Isometric thigh endurance builder.','Wall sits build quadriceps endurance without impact. Great for beginners tracking time progress.','Beginner','Legs','Wall','1. Lean back against a wall, feet hip-width and forward.
2. Slide down until knees are near 90 degrees.
3. Hold 20-40 seconds, breathing normally.
4. Slide up to rest. Repeat 3 times.','Stop if knees hurt. Keep weight through heels, knees over ankles.','https://www.youtube.com/results?search_query=wall+sit+tutorial','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(2,'Jumping Jack','Full-body cardio warm-up classic.','Jumping jacks raise the heart rate quickly and coordinate arms and legs. Easy to scale by stepping instead of jumping.','Beginner','Full body cardio','None','1. Stand with feet together, arms by sides.
2. Jump feet out while raising arms overhead.
3. Jump back to start.
4. Continue rhythmically for 30-60 seconds.','Land softly with bent knees. Choose step-out jacks if jumping is uncomfortable.','https://www.youtube.com/results?search_query=jumping+jack+tutorial','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(2,'High Knees','Running-in-place cardio drill.','High knees improve coordination and heart fitness. Drive knees up while pumping arms.','Intermediate','Legs and Cardio','None','1. Stand tall with a slight forward lean.
2. Drive one knee to hip height.
3. Quickly switch legs as if jogging in place.
4. Continue 20-40 seconds at a controlled pace.','Stay on the balls of the feet and keep the core braced. Slow down if form breaks.','https://www.youtube.com/results?search_query=high+knees+tutorial','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(2,'Mountain Climber','Core-plus-cardio plank drill.','Mountain climbers combine a plank hold with alternating knee drives for heart and core training.','Intermediate','Core and Cardio','None','1. Start in a high plank.
2. Drive one knee toward the chest.
3. Switch legs quickly while keeping hips level.
4. Continue 20-30 seconds.','Keep the lower back flat; do not bounce the hips. Slow the pace if needed.','https://www.youtube.com/results?search_query=mountain+climber+tutorial','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(2,'March in Place','Low-impact cardio starter.','Marching in place is a joint-friendly way to warm up and build a daily movement habit.','Beginner','Cardio','None','1. Stand tall, arms relaxed.
2. Lift one knee to a comfortable height.
3. Swing the opposite arm naturally.
4. Alternate for 1-3 minutes, breathing steadily.','Wear supportive footwear and march on a non-slip surface.','https://www.youtube.com/results?search_query=march+in+place+exercise','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(2,'Burpee','High-intensity full-body conditioner.','Burpees combine squat, plank, push-up and jump. Beginners should use the no-jump, step-back version.','Advanced','Full body','None','1. From standing, hinge and place hands on the floor.
2. Step or jump feet back to a plank.
3. Optional push-up, then return feet to hands.
4. Stand or jump. Repeat 5-10 times.','This is demanding: start with 3-5 reps, rest well, and stop if dizzy.','https://www.youtube.com/results?search_query=burpee+beginner+tutorial','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(2,'Skater Hop','Lateral cardio and agility move.','Skater hops build side-to-side power and balance, useful for sports and coordination.','Intermediate','Legs and Cardio','None','1. Hop sideways to the right, landing on the right foot.
2. Sweep the left foot behind.
3. Hop left and repeat.
4. Continue 20-30 seconds with soft landings.','Land with a bent knee and keep the chest up. Make hops small at first.','https://www.youtube.com/results?search_query=skater+hop+exercise','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(5,'Plank','Core stability foundation.','The forearm plank teaches whole-trunk stiffness that protects the spine during daily tasks.','Beginner','Core','Exercise mat (optional)','1. Rest on forearms and toes, body in one line.
2. Brace the abdomen and squeeze glutes.
3. Breathe normally without sagging.
4. Hold 20-45 seconds. Repeat 3 times.','Stop if the lower back sags or hurts. Drop knees to regress safely.','https://www.youtube.com/results?search_query=forearm+plank+tutorial','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(5,'Side Plank','Oblique and hip stability.','Side planks target the obliques and hip stabilisers, supporting posture and balance.','Intermediate','Obliques','Exercise mat (optional)','1. Lie on one side, elbow under shoulder.
2. Lift hips so head-to-heels align.
3. Hold 15-30 seconds per side.
4. Rest and repeat twice.','Keep the neck neutral. Drop the bottom knee for an easier version.','https://www.youtube.com/results?search_query=side+plank+tutorial','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(5,'Dead Bug','Gentle deep-core coordination.','Dead bugs train the deep abdominals to stabilise the spine while limbs move. Ideal for beginners.','Beginner','Core','Exercise mat','1. Lie on your back, arms to ceiling, knees bent at 90 degrees.
2. Press the lower back gently to the floor.
3. Slowly extend opposite arm and leg.
4. Return and alternate. Do 6-8 per side.','Move slowly; if the back arches, shorten the range. Breathe out on effort.','https://www.youtube.com/results?search_query=dead+bug+exercise','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(5,'Bird Dog','Back-friendly core and balance.','Bird dogs strengthen the posterior chain and teach spinal control without spinal flexion.','Beginner','Back and Core','Exercise mat','1. Start on hands and knees.
2. Extend the right arm and left leg.
3. Hold 3-5 seconds with a flat back.
4. Switch sides. Do 6-8 per side.','Avoid rotating the hips. Keep the neck long and gaze down.','https://www.youtube.com/results?search_query=bird+dog+exercise','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(5,'Bicycle Crunch','Dynamic oblique strengthener.','Bicycle crunches work the rectus abdominis and obliques through controlled rotation.','Intermediate','Abs','Exercise mat','1. Lie back, hands lightly behind head.
2. Bring opposite elbow to knee while extending the other leg.
3. Rotate through the torso, not the neck.
4. Alternate slowly for 10-14 reps.','Do not pull the neck. Keep the lower back heavy on the floor.','https://www.youtube.com/results?search_query=bicycle+crunch+tutorial','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(5,'Superman Hold','Lower-back endurance builder.','Superman holds strengthen the spinal erectors and glutes with gentle extension.','Beginner','Back','Exercise mat','1. Lie face down, arms extended.
2. Lift chest, arms and legs slightly.
3. Hold 10-20 seconds, breathing normally.
4. Rest and repeat 3 times.','Lift low and slow; stop with any sharp back pain.','https://www.youtube.com/results?search_query=superman+hold+exercise','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(3,'Cat-Cow','Spinal mobility flow.','Cat-cow gently mobilises the spine and teaches breath-linked movement. Useful as a warm-up.','Beginner','Spine','Exercise mat','1. Start on hands and knees.
2. Inhale: drop the belly, lift head and tail (cow).
3. Exhale: round the back, tuck chin (cat).
4. Flow for 6-10 breaths.','Move pain-free and keep shoulders away from ears.','https://www.youtube.com/results?search_query=cat+cow+stretch','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(3,'Hip Flexor Stretch','Counteracts sitting posture.','The half-kneeling hip flexor stretch opens the front of the hip after long sitting.','Beginner','Hips','Exercise mat (optional)','1. Kneel on one knee, front foot flat.
2. Tuck the pelvis slightly.
3. Shift forward until a gentle stretch is felt.
4. Hold 20-30 seconds per side.','Keep the stretch gentle; avoid arching the lower back aggressively.','https://www.youtube.com/results?search_query=hip+flexor+stretch','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(3,'Shoulder Mobility Circles','Shoulder warm-up and control.','Controlled arm circles lubricate the shoulder joint and prepare it for pressing movements.','Beginner','Shoulders','None','1. Stand tall, arms out to a T.
2. Make small slow circles forward for 15 seconds.
3. Reverse direction.
4. Progress to larger circles as comfortable.','Stay pain-free; keep ribs down and neck relaxed.','https://www.youtube.com/results?search_query=shoulder+mobility+circles','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(3,'World''s Greatest Stretch','Multi-joint mobility sequence.','This lunge-with-rotation sequence opens hips, thoracic spine and hamstrings in one flow.','Intermediate','Full body mobility','None','1. Step into a deep lunge, hands inside the front foot.
2. Rotate the front-side arm to the ceiling.
3. Straighten the front leg briefly for a hamstring stretch.
4. Switch sides. Do 4 per side.','Move slowly and support the knee if needed. Skip painful ranges.','https://www.youtube.com/results?search_query=worlds+greatest+stretch','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(3,'Thoracic Rotation','Mid-back mobility drill.','Quadruped thoracic rotations restore upper-back rotation lost from desk work.','Beginner','Mid back','Exercise mat','1. On hands and knees, place one hand behind head.
2. Rotate the elbow toward the ceiling.
3. Follow with your eyes.
4. Do 6-8 per side, breathing slowly.','Keep hips stable and movement in the mid-back.','https://www.youtube.com/results?search_query=thoracic+rotation+quadruped','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(4,'Hamstring Stretch','Seated posterior-leg stretch.','A seated hamstring stretch improves tolerance to length and supports comfortable bending.','Beginner','Hamstrings','Chair or mat','1. Sit with one leg extended, toes up.
2. Hinge at the hips with a straight back.
3. Reach toward the shin until mild tension.
4. Hold 20-30 seconds per side.','Never bounce; stretch to mild tension only.','https://www.youtube.com/results?search_query=seated+hamstring+stretch','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(4,'Quadriceps Stretch','Standing front-thigh stretch.','The standing quad stretch balances the front thigh after squats and running.','Beginner','Quadriceps','Wall for balance','1. Stand near a wall, hold one ankle behind you.
2. Keep knees together and stand tall.
3. Gently press the hip forward.
4. Hold 20-30 seconds per side.','Keep knees soft and avoid yanking the foot. Use the wall for balance.','https://www.youtube.com/results?search_query=standing+quad+stretch','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(4,'Child''s Pose','Restful back and shoulder stretch.','Child''s pose gently lengthens the back and lats and is a useful rest position.','Beginner','Back and Shoulders','Exercise mat','1. Kneel, sit hips to heels.
2. Walk hands forward, forehead down.
3. Breathe deeply for 30-60 seconds.
4. Return slowly.','Pad the knees if needed; avoid if painful for the knees.','https://www.youtube.com/results?search_query=childs+pose+stretch','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(6,'Bear Crawl','Coordinated full-body crawler.','Bear crawls build shoulder stability, core control and coordination at low load.','Intermediate','Full body','Clear floor space','1. Start on hands and toes, knees hovering.
2. Crawl opposite hand and foot forward.
3. Keep the back flat and hips low.
4. Crawl 5-10 metres, rest, repeat.','Keep the spine neutral and steps small. Stop if wrists hurt.','https://www.youtube.com/results?search_query=bear+crawl+exercise','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(6,'Step-Up','Functional single-leg strength.','Step-ups mimic stairs and build practical leg strength with minimal equipment.','Beginner','Legs','Sturdy step or bench','1. Face a sturdy step.
2. Place one foot fully on the step.
3. Drive through the heel to stand.
4. Lower slowly. Do 6-10 per side.','Ensure the step is stable; keep the knee over the ankle.','https://www.youtube.com/results?search_query=step+up+exercise','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(6,'Bodyweight Thruster','Squat-to-press combo.','Thrusters link a squat with an overhead reach, training legs, shoulders and coordination without weights.','Intermediate','Full body','None','1. Squat with feet shoulder-width.
2. As you stand, reach both arms overhead.
3. Lower arms as you descend again.
4. Repeat 8-12 times smoothly.','Keep the core braced and avoid arching overhead. Reduce range when tired.','https://www.youtube.com/results?search_query=bodyweight+thruster','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(6,'Inchworm','Hamstring-to-plank flow.','Inchworms combine a hip hinge, plank and walk-back for mobility and core strength.','Intermediate','Hamstrings and Core','Clear floor space','1. From standing, hinge and walk hands to a plank.
2. Hold 2 seconds with a straight body.
3. Walk feet toward hands with straight legs.
4. Stand and repeat 4-6 times.','Bend knees slightly if hamstrings are tight. Keep the neck neutral.','https://www.youtube.com/results?search_query=inchworm+exercise','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(6,'Alternating Lunge','Walking-pattern leg builder.','Alternating lunges train both legs evenly and improve balance for daily movement.','Beginner','Legs','None','1. Stand tall.
2. Step forward into a lunge, both knees near 90 degrees.
3. Push back to start.
4. Alternate legs for 8-12 total reps.','Keep steps moderate and torso upright. Hold a wall if balance is shaky.','https://www.youtube.com/results?search_query=alternating+lunge+tutorial','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE()),
(6,'Farmer''s Carry','Grip and posture carry.','Carrying weight at the sides builds grip, posture and work capacity. Use water bottles at home.','Beginner','Grip and Core','Dumbbells or bottles','1. Hold a weight in each hand.
2. Stand tall, shoulders back.
3. Walk 20-40 metres with steady breathing.
4. Rest and repeat 3 times.','Choose a manageable weight; keep shoulders level, not shrugged.','https://www.youtube.com/results?search_query=farmers+carry+tutorial','~/Content/assets/exercises/placeholder.svg',1,GETUTCDATE(),GETUTCDATE());
GO
USE FitLearnDB;
GO
INSERT INTO LearningModules(Title,Description,DifficultyLevel,SortOrder,IsPublished) VALUES
('Fitness Fundamentals','What fitness really means: components, realistic goals and how to start safely as a beginner.','Beginner',1,1),
('Exercise Safety and Preparation','Warm-ups, technique checklists, environment setup and when to stop or seek advice.','Beginner',2,1),
('Strength Training Basics','How resistance works, key movement patterns and simple progressive overload you can do at home.','Beginner',3,1),
('Cardio Fundamentals','Heart-rate basics, pacing, and building an enjoyable cardio habit without burnout.','Beginner',4,1),
('Core Training','What the core does, bracing, and safe progression from dead bugs to planks.','Beginner',5,1),
('Mobility and Flexibility','The difference between mobility and flexibility, plus routines for hips, spine and shoulders.','Beginner',6,1),
('Building a Sustainable Workout Routine','Designing a weekly routine around your goal, level and schedule - and sticking to it.','Intermediate',7,1),
('Tracking Progress and Healthy Habits','Logging workouts, reading trends, sleep and recovery habits that support consistency.','Intermediate',8,1);
GO
/* 32 lessons, 4 per module */
INSERT INTO Lessons(ModuleID,Title,Content,VideoUrl,SortOrder,DurationMinutes,IsPublished) VALUES
(1,'What Is Fitness, Really?','Fitness has several components: cardiovascular endurance, muscular strength, muscular endurance, flexibility and body composition. You do not need to master all of them at once. This lesson explains each component in plain language, helps you pick one starting focus that matches your goal, and sets realistic expectations: most progress comes from regular moderate sessions, not occasional extreme ones. Keep a simple weekly note of what you did and how you felt.','https://www.youtube.com/results?search_query=components+of+fitness+explained',1,8,1),
(1,'Setting a Realistic First Goal','A good first goal is specific, small and time-bound, for example: walk briskly for 20 minutes three times this week. This lesson shows how to turn vague wishes like get fit into observable actions, how to adjust when life gets busy, and why process goals (sessions completed) beat outcome goals (a number on a scale) for beginners. You will draft one two-week goal at the end.','https://www.youtube.com/results?search_query=setting+realistic+fitness+goals',2,10,1),
(1,'How Adaptation Works','Your body improves when training is slightly harder than usual, followed by rest. This lesson explains the stress-recovery-adaptation cycle, why rest days are productive, and why soreness alone is a poor measure of a good session. You will learn the 10 percent guideline for gradually increasing volume and the signs you progressed too fast.','https://www.youtube.com/results?search_query=how+exercise+adaptation+works',3,10,1),
(1,'Your First Two Weeks','A sample fortnight: three 20-minute sessions mixing marching, squats, planks and stretching, with rest or gentle walks between. This lesson gives a printable-style checklist, explains how to rate effort from 1 to 10, and shows when to repeat a week versus move on. The aim is finishing each session feeling you could do a little more.','https://www.youtube.com/results?search_query=beginner+two+week+workout+plan',4,12,1),
(2,'Warming Up Well','A good warm-up raises body temperature, lubricates joints and rehearses upcoming moves. This lesson presents a 5-minute template: 2 minutes of gentle cardio (marching or step-outs), 2 minutes of mobility (cat-cow, hip circles), and 1 minute of rehearsal (easy squats or wall push-ups). You will learn how warm-up effort should feel easy and how to shorten it honestly on busy days.','https://www.youtube.com/results?search_query=proper+warm+up+routine',1,8,1),
(2,'Technique Checklist for Every Rep','Safe reps share the same recipe: neutral spine, controlled breathing, joints tracking naturally, and pain-free range. This lesson gives a five-point checklist you can run through before squats, pushes and hinges, plus common faults (knees collapsing, sagging planks, shrugged shoulders) and simple fixes. Practise the checklist with one easy set of each pattern.','https://www.youtube.com/results?search_query=exercise+form+checklist',2,10,1),
(2,'Environment and Equipment Setup','You need less than you think: non-slip floor, supportive shoes, water, and a stable support for balance. This lesson covers checking your space, choosing household alternatives (sturdy chair, step, water bottles), and storing things safely. It also explains footwear basics and when barefoot on a mat is fine versus when shoes help.','https://www.youtube.com/results?search_query=home+workout+setup+safety',3,8,1),
(2,'When to Stop and Seek Advice','Exercise should feel challenging but not alarming. This lesson lists normal signals (muscular burn, mild breathlessness) versus stop signals (sharp pain, chest pain, dizziness, joint swelling). It explains the difference between education and medical advice, and encourages consulting a qualified professional for persistent symptoms. FitLearn never diagnoses or treats conditions.','https://www.youtube.com/results?search_query=when+to+stop+exercising+warning+signs',4,10,1),
(3,'Understanding Resistance Training','Resistance training means muscles working against load: bodyweight, bands or household objects. This lesson explains sets, reps, rest and tempo in plain terms, why 2-3 sessions per week beat one long session, and how to pick a starting level where the last two reps feel challenging but controlled.','https://www.youtube.com/results?search_query=resistance+training+basics+beginners',1,10,1),
(3,'Proper Squat Technique','The squat is a sit-back-and-down pattern. This lesson breaks it into stance, descent, and drive: feet shoulder-width, knees tracking over toes, chest proud, weight through mid-foot and heels. You will learn three regressions (chair-assisted, reduced depth, wall-supported) and two things to avoid: knees collapsing and heels lifting. Practise 2 sets of 8 slow reps.','https://www.youtube.com/results?search_query=proper+squat+technique+beginners',2,12,1),
(3,'Push, Pull and Hinge Patterns','Beyond squats, most strength comes from pushes (push-ups), pulls (rows with a band or table), and hinges (glute bridges). This lesson maps each pattern to daily life (pushing a door, lifting shopping, standing from a chair) and gives one beginner exercise per pattern with sets and rest. You will assemble a balanced 20-minute full-body session.','https://www.youtube.com/results?search_query=push+pull+hinge+movement+patterns',3,12,1),
(3,'Progressive Training Principles','To keep improving, gradually do a little more: one extra rep, one extra set, or slightly longer holds. This lesson explains progressive overload without jargon, the double-progression method (add reps, then sets), and how to deload for a week when progress stalls. You will plan your next four weeks on one page.','https://www.youtube.com/results?search_query=progressive+overload+explained+simply',4,10,1),
(4,'What Cardio Does for You','Cardio strengthens the heart and lungs, improves stamina and mood, and supports healthy weight management alongside nutrition and sleep. This lesson explains resting versus working heart rate in simple terms, why you do not need to feel exhausted for cardio to count, and how short bouts add up across the day.','https://www.youtube.com/results?search_query=benefits+of+cardio+explained',1,8,1),
(4,'Pacing and the Talk Test','Intensity can be judged without gadgets: if you can speak in short sentences, you are in a sustainable zone; gasping means slow down. This lesson teaches the 1-10 effort scale, how to structure intervals (1 minute brisk, 2 minutes easy), and why most beginners improve fastest with mostly easy sessions plus one slightly harder day.','https://www.youtube.com/results?search_query=talk+test+cardio+pacing',2,10,1),
(4,'Low-Impact Cardio Options','Jumping is optional. This lesson compares marching, step-outs, step-ups, cycling-style leg drives and brisk walking, rating each for joint-friendliness and space needs. You will build a 15-minute low-impact circuit and learn how to make it harder by adding minutes before adding impact.','https://www.youtube.com/results?search_query=low+impact+cardio+beginners',3,10,1),
(4,'Building a Cardio Habit','Consistency beats intensity. This lesson applies habit design: anchor sessions to existing routines, prepare clothes the night before, track streaks without perfectionism, and plan a restart protocol after missed days. You will commit to a minimum viable session (even 10 minutes) so the habit survives busy weeks.','https://www.youtube.com/results?search_query=how+to+build+cardio+habit',4,8,1),
(5,'Meet Your Core','The core is a team: abdominals, obliques, back extensors, diaphragm and pelvic floor working to stabilise the trunk. This lesson explains bracing (gentle tightening as if expecting a light tap), breathing behind the brace, and why endless crunches are not required for a strong midsection.','https://www.youtube.com/results?search_query=what+is+the+core+explained',1,8,1),
(5,'Bracing and Breathing','Good core work starts with breath: inhale to prepare, exhale on effort, never hold your breath to strain. This lesson teaches the dead-bug breathing drill, how to tell the difference between bracing and bearing down, and a two-minute daily practice that transfers to squats, carries and planks.','https://www.youtube.com/results?search_query=how+to+brace+core+breathing',2,8,1),
(5,'From Dead Bugs to Planks','A safe progression ladder: dead bug, bird dog, short plank, full plank, side plank. This lesson gives hold times and form cues for each step, rules for moving up (clean form for the full target time on two sessions), and regressions if the lower back complains. You will test your current level this week.','https://www.youtube.com/results?search_query=core+progression+dead+bug+to+plank',3,12,1),
(5,'Common Core Mistakes','Pulling the neck, arching the back, and rushing reps are the big three. This lesson shows how to film a quick self-check, what to look for from the side view, and one fix per mistake. It closes with a 10-minute balanced core session combining one brace drill, one hold and one rotation-free movement.','https://www.youtube.com/results?search_query=common+core+exercise+mistakes',4,10,1),
(6,'Mobility Versus Flexibility','Mobility is usable range with control; flexibility is passive range. This lesson explains why both matter, how to test hips, shoulders and spine simply, and why aggressive stretching before strength work can temporarily reduce power - save long holds for after sessions or separate days.','https://www.youtube.com/results?search_query=mobility+vs+flexibility+explained',1,8,1),
(6,'Hips That Sit Less','Long sitting shortens hip flexors and weakens glutes. This lesson gives a 6-minute desk-break routine: half-kneeling hip flexor stretch, glute bridges, and standing marches, with cues for pelvic position. You will schedule two micro-breaks daily and notice stair and walking comfort within two weeks.','https://www.youtube.com/results?search_query=hip+mobility+routine+for+sitting',2,10,1),
(6,'Happy Spine Routine','Cat-cow, thoracic rotation and child''s pose form a gentle spinal sequence. This lesson explains segmental movement, how to breathe into the stretch, and modifications for stiff backs. Practise the 5-minute flow before bed twice this week and record how morning stiffness feels.','https://www.youtube.com/results?search_query=spine+mobility+routine+beginners',3,10,1),
(6,'Shoulders and Posture','Rounded shoulders often reflect weak mid-back and tight chest rather than bad willpower. This lesson pairs wall slides and doorway chest openers with rows, teaching a tall-but-relaxed posture cue: ribs down, shoulders wide, chin gently tucked. You will add one posture reset to each workout.','https://www.youtube.com/results?search_query=shoulder+mobility+posture+routine',4,10,1),
(7,'Designing Your Week','Most members thrive on 2-4 sessions of 20-40 minutes. This lesson shows three templates (2-day full body, 3-day mixed, 4-day upper/lower-light), how to place rest days, and how to match session length to your calendar honestly. You will draft next week''s sessions with exact days and times.','https://www.youtube.com/results?search_query=how+to+design+weekly+workout+routine',1,12,1),
(7,'Matching Training to Your Goal','Strength goals need progressive resistance; endurance needs gradual minutes; flexibility needs frequent short holds. This lesson maps each FitLearn goal to session ingredients and exercise categories, so plan choices stop being guesses. Includes a one-page goal-to-exercise map you can reuse when creating plans.','https://www.youtube.com/results?search_query=match+workout+to+fitness+goal',2,10,1),
(7,'Recovery and Consistency','Muscles grow between sessions. This lesson covers sleep basics, easy-day activities (walks, gentle mobility), and soreness management (light movement, hydration, patience). You will learn the green-amber-red readiness check to decide whether to train, adapt or rest today.','https://www.youtube.com/results?search_query=recovery+and+consistency+fitness',3,10,1),
(7,'Staying Motivated Without Burnout','Motivation follows action. This lesson teaches implementation intentions (if-then plans), the two-day rule (never miss twice), and kind self-talk after setbacks. You will write a personal if-then plan and a minimum session for low-energy days so progress survives imperfect weeks.','https://www.youtube.com/results?search_query=stay+motivated+exercise+without+burnout',4,10,1),
(8,'Logging Workouts That Teach You','A useful log records date, plan, minutes, effort and one line of reflection - not just numbers. This lesson shows FitLearn''s log fields, how to write honest notes (slept poorly, great energy), and how trainers read logs for patterns. You will log your next session within 24 hours.','https://www.youtube.com/results?search_query=how+to+log+workouts+effectively',1,8,1),
(8,'Reading Your Trends','One session is noise; four weeks is signal. This lesson teaches simple trend reading: total minutes per week, sessions per week, average effort, and quiz progress side by side. You will review a sample month, spot the real story (consistency improved even when one week dipped), and apply it to your own history.','https://www.youtube.com/results?search_query=how+to+track+fitness+progress',2,10,1),
(8,'Sleep, Steps and Recovery Habits','Training is one slice; sleep, daily steps and regular meals support it. This lesson gives realistic targets (consistent bedtime, 7-9 hours, a daily walk) and shows how poor sleep raises perceived effort. You will pick one recovery habit to practise alongside workouts for two weeks.','https://www.youtube.com/results?search_query=sleep+and+recovery+for+fitness',3,10,1),
(8,'Your Next 30 Days','Bring it together: one goal, 2-3 weekly sessions, one mobility routine, weekly log review, and one quiz per module. This lesson provides a 30-day calendar template, check-in prompts, and criteria for repeating versus advancing. Finish by scheduling your first review date in FitLearn''s progress page.','https://www.youtube.com/results?search_query=30+day+fitness+plan+beginners',4,12,1);
GO
USE FitLearnDB;
GO
INSERT INTO Quizzes(ModuleID,Title,Description,PassingScorePercent,IsPublished) VALUES
((SELECT ModuleID FROM LearningModules WHERE Title='Fitness Fundamentals'),'Fitness Fundamentals Check','Five questions on fitness components, goals and adaptation.',70,1),
((SELECT ModuleID FROM LearningModules WHERE Title='Exercise Safety and Preparation'),'Safety Essentials Check','Warm-ups, technique and stop signals.',70,1),
((SELECT ModuleID FROM LearningModules WHERE Title='Strength Training Basics'),'Strength Training Knowledge Check','Sets, reps, squat form and progression.',70,1),
((SELECT ModuleID FROM LearningModules WHERE Title='Cardio Fundamentals'),'Cardio Knowledge Check','Pacing, talk test and low-impact options.',70,1),
((SELECT ModuleID FROM LearningModules WHERE Title='Core Training'),'Core Training Check','Bracing, progressions and common mistakes.',70,1),
((SELECT ModuleID FROM LearningModules WHERE Title='Mobility and Flexibility'),'Mobility and Flexibility Check','Definitions, hip and spine routines.',70,1),
((SELECT ModuleID FROM LearningModules WHERE Title='Building a Sustainable Workout Routine'),'Routine Builder Check','Weekly design, goal matching and recovery.',70,1),
((SELECT ModuleID FROM LearningModules WHERE Title='Tracking Progress and Healthy Habits'),'Progress and Habits Check','Logging, trends, sleep and 30-day planning.',70,1);
GO
/* --- Quiz 1 questions --- */
INSERT INTO Questions(QuizID,QuestionText,QuestionType,Marks,SortOrder) VALUES
((SELECT QuizID FROM Quizzes WHERE Title='Fitness Fundamentals Check'),'Which of these is a component of fitness?', 'SingleChoice',1,1),
((SELECT QuizID FROM Quizzes WHERE Title='Fitness Fundamentals Check'),'A good first fitness goal should be:','SingleChoice',1,2),
((SELECT QuizID FROM Quizzes WHERE Title='Fitness Fundamentals Check'),'The stress-recovery-adaptation cycle means:','SingleChoice',1,3),
((SELECT QuizID FROM Quizzes WHERE Title='Fitness Fundamentals Check'),'Which statements describe sensible beginner training?','MultipleChoice',2,4),
((SELECT QuizID FROM Quizzes WHERE Title='Fitness Fundamentals Check'),'Muscle soreness alone proves a session was effective.','TrueFalse',1,5),
((SELECT QuizID FROM Quizzes WHERE Title='Fitness Fundamentals Check'),'Logging how you felt after sessions is useful.','TrueFalse',1,6);
GO
INSERT INTO QuestionOptions(QuestionID,OptionText,IsCorrect,SortOrder) VALUES
((SELECT QuestionID FROM Questions WHERE QuestionText='Which of these is a component of fitness?'),'Cardiovascular endurance',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which of these is a component of fitness?'),'Shoe brand',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which of these is a component of fitness?'),'Gym membership price',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which of these is a component of fitness?'),'Screen size',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='A good first fitness goal should be:'),'Specific, small and time-bound',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='A good first fitness goal should be:'),'Vague and extreme',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='A good first fitness goal should be:'),'Focused only on one perfect workout',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='A good first fitness goal should be:'),'Unchanged no matter what happens',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='The stress-recovery-adaptation cycle means:'),'Training plus rest produces improvement',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='The stress-recovery-adaptation cycle means:'),'Rest days erase all progress',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='The stress-recovery-adaptation cycle means:'),'Harder is always better',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='The stress-recovery-adaptation cycle means:'),'Only supplements cause adaptation',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which statements describe sensible beginner training?'),'Regular moderate sessions',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which statements describe sensible beginner training?'),'Gradual progression over weeks',1,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which statements describe sensible beginner training?'),'One extreme session per month',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which statements describe sensible beginner training?'),'Ignoring pain signals',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Muscle soreness alone proves a session was effective.'),'True',0,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Muscle soreness alone proves a session was effective.'),'False',1,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Logging how you felt after sessions is useful.'),'True',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Logging how you felt after sessions is useful.'),'False',0,2);
GO
/* --- Quiz 2 --- */
INSERT INTO Questions(QuizID,QuestionText,QuestionType,Marks,SortOrder) VALUES
((SELECT QuizID FROM Quizzes WHERE Title='Safety Essentials Check'),'A good 5-minute warm-up includes:','SingleChoice',1,1),
((SELECT QuizID FROM Quizzes WHERE Title='Safety Essentials Check'),'Which are part of the safe-rep checklist?','MultipleChoice',2,2),
((SELECT QuizID FROM Quizzes WHERE Title='Safety Essentials Check'),'Sharp joint pain during exercise means:','SingleChoice',1,3),
((SELECT QuizID FROM Quizzes WHERE Title='Safety Essentials Check'),'Warming up should feel maximal and exhausting.','TrueFalse',1,4),
((SELECT QuizID FROM Quizzes WHERE Title='Safety Essentials Check'),'A non-slip surface and water nearby are sensible setup steps.','TrueFalse',1,5);
GO
INSERT INTO QuestionOptions(QuestionID,OptionText,IsCorrect,SortOrder) VALUES
((SELECT QuestionID FROM Questions WHERE QuestionText='A good 5-minute warm-up includes:'),'Gentle cardio, mobility and rehearsal',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='A good 5-minute warm-up includes:'),'Maximal sprints immediately',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='A good 5-minute warm-up includes:'),'Long static stretching only',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='A good 5-minute warm-up includes:'),'Skipping warm-up to save time',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which are part of the safe-rep checklist?'),'Neutral spine',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which are part of the safe-rep checklist?'),'Controlled breathing',1,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which are part of the safe-rep checklist?'),'Holding your breath and straining',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which are part of the safe-rep checklist?'),'Training through sharp pain',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Sharp joint pain during exercise means:'),'Stop and seek appropriate advice',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Sharp joint pain during exercise means:'),'Push harder to fix it',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Sharp joint pain during exercise means:'),'It is always harmless',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='Sharp joint pain during exercise means:'),'Add more weight immediately',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Warming up should feel maximal and exhausting.'),'True',0,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Warming up should feel maximal and exhausting.'),'False',1,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='A non-slip surface and water nearby are sensible setup steps.'),'True',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='A non-slip surface and water nearby are sensible setup steps.'),'False',0,2);
GO
/* --- Quiz 3 --- */
INSERT INTO Questions(QuizID,QuestionText,QuestionType,Marks,SortOrder) VALUES
((SELECT QuizID FROM Quizzes WHERE Title='Strength Training Knowledge Check'),'In strength training, a repetition (rep) is:','SingleChoice',1,1),
((SELECT QuizID FROM Quizzes WHERE Title='Strength Training Knowledge Check'),'Good squat form includes:','MultipleChoice',2,2),
((SELECT QuizID FROM Quizzes WHERE Title='Strength Training Knowledge Check'),'Progressive overload for beginners can mean:','SingleChoice',1,3),
((SELECT QuizID FROM Quizzes WHERE Title='Strength Training Knowledge Check'),'Two to three short strength sessions per week beats one rare long session for beginners.','TrueFalse',1,4),
((SELECT QuizID FROM Quizzes WHERE Title='Strength Training Knowledge Check'),'Knees collapsing inward during squats is ideal form.','TrueFalse',1,5);
GO
INSERT INTO QuestionOptions(QuestionID,OptionText,IsCorrect,SortOrder) VALUES
((SELECT QuestionID FROM Questions WHERE QuestionText='In strength training, a repetition (rep) is:'),'One complete performance of the movement',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='In strength training, a repetition (rep) is:'),'The rest period between sets',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='In strength training, a repetition (rep) is:'),'A type of protein shake',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='In strength training, a repetition (rep) is:'),'A warm-up stretch',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Good squat form includes:'),'Knees tracking over toes',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Good squat form includes:'),'Chest lifted, weight through mid-foot',1,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Good squat form includes:'),'Heels lifting off the floor',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='Good squat form includes:'),'Rounded lower back',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Progressive overload for beginners can mean:'),'Adding one rep or set gradually',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Progressive overload for beginners can mean:'),'Doubling all weights every session',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Progressive overload for beginners can mean:'),'Training to failure daily',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='Progressive overload for beginners can mean:'),'Skipping rest weeks forever',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Two to three short strength sessions per week beats one rare long session for beginners.'),'True',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Two to three short strength sessions per week beats one rare long session for beginners.'),'False',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Knees collapsing inward during squats is ideal form.'),'True',0,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Knees collapsing inward during squats is ideal form.'),'False',1,2);
GO
/* --- Quiz 4 --- */
INSERT INTO Questions(QuizID,QuestionText,QuestionType,Marks,SortOrder) VALUES
((SELECT QuizID FROM Quizzes WHERE Title='Cardio Knowledge Check'),'The talk test helps you:','SingleChoice',1,1),
((SELECT QuizID FROM Quizzes WHERE Title='Cardio Knowledge Check'),'Which are sensible low-impact cardio options?','MultipleChoice',2,2),
((SELECT QuizID FROM Quizzes WHERE Title='Cardio Knowledge Check'),'Most beginners improve fastest with:','SingleChoice',1,3),
((SELECT QuizID FROM Quizzes WHERE Title='Cardio Knowledge Check'),'Short bouts of movement across the day can add up.','TrueFalse',1,4),
((SELECT QuizID FROM Quizzes WHERE Title='Cardio Knowledge Check'),'Every cardio session must leave you exhausted to count.','TrueFalse',1,5);
GO
INSERT INTO QuestionOptions(QuestionID,OptionText,IsCorrect,SortOrder) VALUES
((SELECT QuestionID FROM Questions WHERE QuestionText='The talk test helps you:'),'Judge intensity by ability to speak',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='The talk test helps you:'),'Measure shoe size',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='The talk test helps you:'),'Replace warming up',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='The talk test helps you:'),'Diagnose illness',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which are sensible low-impact cardio options?'),'Marching in place',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which are sensible low-impact cardio options?'),'Brisk walking',1,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which are sensible low-impact cardio options?'),'Maximal box jumps for beginners',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which are sensible low-impact cardio options?'),'Sprinting on ice',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Most beginners improve fastest with:'),'Mostly easy sessions plus one slightly harder day',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Most beginners improve fastest with:'),'All-out efforts every day',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Most beginners improve fastest with:'),'No cardio at all',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='Most beginners improve fastest with:'),'Only stretching',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Short bouts of movement across the day can add up.'),'True',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Short bouts of movement across the day can add up.'),'False',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Every cardio session must leave you exhausted to count.'),'True',0,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Every cardio session must leave you exhausted to count.'),'False',1,2);
GO
USE FitLearnDB;
GO
/* --- Quiz 5 --- */
INSERT INTO Questions(QuizID,QuestionText,QuestionType,Marks,SortOrder) VALUES
((SELECT QuizID FROM Quizzes WHERE Title='Core Training Check'),'Bracing the core means:','SingleChoice',1,1),
((SELECT QuizID FROM Quizzes WHERE Title='Core Training Check'),'A safe core progression order is:','SingleChoice',1,2),
((SELECT QuizID FROM Quizzes WHERE Title='Core Training Check'),'Which are common core mistakes?','MultipleChoice',2,3),
((SELECT QuizID FROM Quizzes WHERE Title='Core Training Check'),'You should hold your breath and strain on every core rep.','TrueFalse',1,4),
((SELECT QuizID FROM Quizzes WHERE Title='Core Training Check'),'Endless crunches are required for a strong midsection.','TrueFalse',1,5);
GO
INSERT INTO QuestionOptions(QuestionID,OptionText,IsCorrect,SortOrder) VALUES
((SELECT QuestionID FROM Questions WHERE QuestionText='Bracing the core means:'),'Gentle tightening as if expecting a light tap',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Bracing the core means:'),'Holding breath until dizzy',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Bracing the core means:'),'Arching the back hard',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='Bracing the core means:'),'Relaxing the trunk fully',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='A safe core progression order is:'),'Dead bug to bird dog to plank to side plank',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='A safe core progression order is:'),'Side plank first, then anything',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='A safe core progression order is:'),'Only full planks from day one',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='A safe core progression order is:'),'Skip bracing entirely',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which are common core mistakes?'),'Pulling the neck',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which are common core mistakes?'),'Arching the lower back',1,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which are common core mistakes?'),'Slow controlled breathing',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which are common core mistakes?'),'Neutral spine',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='You should hold your breath and strain on every core rep.'),'True',0,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='You should hold your breath and strain on every core rep.'),'False',1,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Endless crunches are required for a strong midsection.'),'True',0,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Endless crunches are required for a strong midsection.'),'False',1,2);
GO
/* --- Quiz 6 --- */
INSERT INTO Questions(QuizID,QuestionText,QuestionType,Marks,SortOrder) VALUES
((SELECT QuizID FROM Quizzes WHERE Title='Mobility and Flexibility Check'),'Mobility differs from flexibility because it is:','SingleChoice',1,1),
((SELECT QuizID FROM Quizzes WHERE Title='Mobility and Flexibility Check'),'Which sequence gently mobilises the spine?','SingleChoice',1,2),
((SELECT QuizID FROM Quizzes WHERE Title='Mobility and Flexibility Check'),'Good stretching practice includes:','MultipleChoice',2,3),
((SELECT QuizID FROM Quizzes WHERE Title='Mobility and Flexibility Check'),'Long aggressive holds are best immediately before heavy strength sets.','TrueFalse',1,4),
((SELECT QuizID FROM Quizzes WHERE Title='Mobility and Flexibility Check'),'Short daily mobility breaks can help desk workers.','TrueFalse',1,5);
GO
INSERT INTO QuestionOptions(QuestionID,OptionText,IsCorrect,SortOrder) VALUES
((SELECT QuestionID FROM Questions WHERE QuestionText='Mobility differs from flexibility because it is:'),'Usable range with control',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Mobility differs from flexibility because it is:'),'Passive range only',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Mobility differs from flexibility because it is:'),'A type of cardio',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='Mobility differs from flexibility because it is:'),'Unrelated to joints',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which sequence gently mobilises the spine?'),'Cat-cow, thoracic rotation and child''s pose',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which sequence gently mobilises the spine?'),'Maximal backbends on day one',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which sequence gently mobilises the spine?'),'Only neck circles',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which sequence gently mobilises the spine?'),'Holding breath motionless',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Good stretching practice includes:'),'Mild tension without bouncing',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Good stretching practice includes:'),'Slow breathing',1,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Good stretching practice includes:'),'Bouncing aggressively',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='Good stretching practice includes:'),'Stretching into sharp pain',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Long aggressive holds are best immediately before heavy strength sets.'),'True',0,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Long aggressive holds are best immediately before heavy strength sets.'),'False',1,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Short daily mobility breaks can help desk workers.'),'True',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Short daily mobility breaks can help desk workers.'),'False',0,2);
GO
/* --- Quiz 7 --- */
INSERT INTO Questions(QuizID,QuestionText,QuestionType,Marks,SortOrder) VALUES
((SELECT QuizID FROM Quizzes WHERE Title='Routine Builder Check'),'A sustainable week for most members is:','SingleChoice',1,1),
((SELECT QuizID FROM Quizzes WHERE Title='Routine Builder Check'),'Matching training to goals means:','SingleChoice',1,2),
((SELECT QuizID FROM Quizzes WHERE Title='Routine Builder Check'),'Which support consistency?','MultipleChoice',2,3),
((SELECT QuizID FROM Quizzes WHERE Title='Routine Builder Check'),'Rest days can be productive.','TrueFalse',1,4),
((SELECT QuizID FROM Quizzes WHERE Title='Routine Builder Check'),'Missing one session means the whole plan failed.','TrueFalse',1,5);
GO
INSERT INTO QuestionOptions(QuestionID,OptionText,IsCorrect,SortOrder) VALUES
((SELECT QuestionID FROM Questions WHERE QuestionText='A sustainable week for most members is:'),'Two to four sessions of 20-40 minutes',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='A sustainable week for most members is:'),'Seven maximal daily sessions',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='A sustainable week for most members is:'),'One session per month',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='A sustainable week for most members is:'),'No rest days ever',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Matching training to goals means:'),'Strength goals use progressive resistance; endurance builds minutes',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Matching training to goals means:'),'All goals need identical sessions',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Matching training to goals means:'),'Goals do not affect exercise choice',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='Matching training to goals means:'),'Only advanced moves count',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which support consistency?'),'Scheduled days and times',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which support consistency?'),'A minimum session for low-energy days',1,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which support consistency?'),'All-or-nothing thinking',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='Which support consistency?'),'Skipping sleep regularly',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Rest days can be productive.'),'True',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Rest days can be productive.'),'False',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Missing one session means the whole plan failed.'),'True',0,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Missing one session means the whole plan failed.'),'False',1,2);
GO
/* --- Quiz 8 --- */
INSERT INTO Questions(QuizID,QuestionText,QuestionType,Marks,SortOrder) VALUES
((SELECT QuizID FROM Quizzes WHERE Title='Progress and Habits Check'),'A useful workout log records:','SingleChoice',1,1),
((SELECT QuizID FROM Quizzes WHERE Title='Progress and Habits Check'),'To read trends you should compare:','SingleChoice',1,2),
((SELECT QuizID FROM Quizzes WHERE Title='Progress and Habits Check'),'Recovery habits that support training include:','MultipleChoice',2,3),
((SELECT QuizID FROM Quizzes WHERE Title='Progress and Habits Check'),'One session is enough to judge a whole programme.','TrueFalse',1,4),
((SELECT QuizID FROM Quizzes WHERE Title='Progress and Habits Check'),'A consistent bedtime supports training.','TrueFalse',1,5);
GO
INSERT INTO QuestionOptions(QuestionID,OptionText,IsCorrect,SortOrder) VALUES
((SELECT QuestionID FROM Questions WHERE QuestionText='A useful workout log records:'),'Date, plan, minutes, effort and a short reflection',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='A useful workout log records:'),'Only the gym brand name',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='A useful workout log records:'),'Other people''s results',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='A useful workout log records:'),'Nothing at all',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='To read trends you should compare:'),'Several weeks of minutes, sessions and effort',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='To read trends you should compare:'),'A single workout in isolation',0,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='To read trends you should compare:'),'Only one day''s soreness',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='To read trends you should compare:'),'Social media highlights',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='Recovery habits that support training include:'),'Consistent sleep schedule',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='Recovery habits that support training include:'),'Regular daily walks',1,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='Recovery habits that support training include:'),'Skipping meals routinely',0,3),
((SELECT QuestionID FROM Questions WHERE QuestionText='Recovery habits that support training include:'),'Staying up very late daily',0,4),
((SELECT QuestionID FROM Questions WHERE QuestionText='One session is enough to judge a whole programme.'),'True',0,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='One session is enough to judge a whole programme.'),'False',1,2),
((SELECT QuestionID FROM Questions WHERE QuestionText='A consistent bedtime supports training.'),'True',1,1),
((SELECT QuestionID FROM Questions WHERE QuestionText='A consistent bedtime supports training.'),'False',0,2);
GO
USE FitLearnDB;
GO
/* Demo plans (member2=3, member3=4, member4=5, member5=6) */
INSERT INTO WorkoutPlans(UserID,PlanName,Description,Goal,FitnessLevel,DaysPerWeek,EstimatedDurationMinutes,IsActive,CreatedAt,UpdatedAt) VALUES
(2,'Beginner Full-Body Starter','Three easy full-body sessions using bodyweight basics.','General Fitness','Beginner',3,30,1,GETUTCDATE(),GETUTCDATE()),
(3,'Strength Foundations','Three strength days built on squats, pushes and hinges.','Strength','Intermediate',3,45,1,GETUTCDATE(),GETUTCDATE()),
(3,'Cardio Top-Up','Two short cardio sessions alongside strength work.','Endurance','Intermediate',2,25,1,GETUTCDATE(),GETUTCDATE()),
(4,'Gentle Mobility Flow','Daily-friendly mobility routine for hips, spine and shoulders.','Mobility','Beginner',4,20,1,GETUTCDATE(),GETUTCDATE()),
(5,'Endurance Builder','Three progressive cardio sessions with warm-ups.','Endurance','Intermediate',3,35,1,GETUTCDATE(),GETUTCDATE()),
(6,'First Two Weeks','A light starter plan: short mixed sessions.','Healthy Lifestyle','Beginner',2,20,1,GETUTCDATE(),GETUTCDATE());
GO
INSERT INTO PlanExercises(WorkoutPlanID,ExerciseID,SortOrder,Sets,Repetitions,DurationSeconds,RestSeconds,Notes)
SELECT 1, ExerciseID, 1, 2, 10, NULL, 60, 'Go slow, perfect form' FROM Exercises WHERE ExerciseName='Bodyweight Squat'
UNION ALL SELECT 1, ExerciseID, 2, 2, 8, NULL, 60, 'Elevate hands if needed' FROM Exercises WHERE ExerciseName='Push-Up'
UNION ALL SELECT 1, ExerciseID, 3, NULL, NULL, 30, 30, 'Hold steady' FROM Exercises WHERE ExerciseName='Plank'
UNION ALL SELECT 1, ExerciseID, 4, 2, 8, NULL, 45, NULL FROM Exercises WHERE ExerciseName='Glute Bridge'
UNION ALL SELECT 2, ExerciseID, 1, 3, 10, NULL, 90, NULL FROM Exercises WHERE ExerciseName='Bodyweight Squat'
UNION ALL SELECT 2, ExerciseID, 2, 3, 8, NULL, 90, NULL FROM Exercises WHERE ExerciseName='Push-Up'
UNION ALL SELECT 2, ExerciseID, 3, 3, 8, NULL, 90, 'Each leg' FROM Exercises WHERE ExerciseName='Split Squat'
UNION ALL SELECT 2, ExerciseID, 4, NULL, NULL, 40, 60, NULL FROM Exercises WHERE ExerciseName='Plank'
UNION ALL SELECT 3, ExerciseID, 1, NULL, NULL, 60, 30, 'Easy pace' FROM Exercises WHERE ExerciseName='March in Place'
UNION ALL SELECT 3, ExerciseID, 2, NULL, NULL, 40, 30, NULL FROM Exercises WHERE ExerciseName='Jumping Jack'
UNION ALL SELECT 4, ExerciseID, 1, 1, 8, NULL, 30, 'Slow flow' FROM Exercises WHERE ExerciseName='Cat-Cow'
UNION ALL SELECT 4, ExerciseID, 2, 1, 6, NULL, 30, 'Per side' FROM Exercises WHERE ExerciseName='Hip Flexor Stretch'
UNION ALL SELECT 4, ExerciseID, 3, 1, 6, NULL, 30, NULL FROM Exercises WHERE ExerciseName='Thoracic Rotation'
UNION ALL SELECT 4, ExerciseID, 4, 1, 1, 60, 30, 'Relax and breathe' FROM Exercises WHERE ExerciseName='Child''s Pose'
UNION ALL SELECT 5, ExerciseID, 1, NULL, NULL, 120, 60, 'Warm-up march' FROM Exercises WHERE ExerciseName='March in Place'
UNION ALL SELECT 5, ExerciseID, 2, NULL, NULL, 60, 60, NULL FROM Exercises WHERE ExerciseName='High Knees'
UNION ALL SELECT 5, ExerciseID, 3, 2, 10, NULL, 60, NULL FROM Exercises WHERE ExerciseName='Step-Up'
UNION ALL SELECT 6, ExerciseID, 1, 1, 8, NULL, 60, 'Easy' FROM Exercises WHERE ExerciseName='Bodyweight Squat'
UNION ALL SELECT 6, ExerciseID, 2, 1, 6, NULL, 60, NULL FROM Exercises WHERE ExerciseName='Bird Dog'
UNION ALL SELECT 6, ExerciseID, 3, NULL, NULL, 60, 30, 'Gentle' FROM Exercises WHERE ExerciseName='March in Place';
GO
/* Progress logs: varied states */
INSERT INTO ProgressLogs(UserID,WorkoutPlanID,WorkoutDate,DurationMinutes,CaloriesBurned,Notes,CreatedAt) VALUES
(2,1,CAST(DATEADD(day,-1,GETUTCDATE()) AS DATE),30,180,'Felt good, squats improving.',GETUTCDATE()),
(2,1,CAST(DATEADD(day,-3,GETUTCDATE()) AS DATE),28,160,'Plank 2x30s held.',GETUTCDATE()),
(2,1,CAST(DATEADD(day,-6,GETUTCDATE()) AS DATE),25,150,'Easy session after busy day.',GETUTCDATE()),
(2,NULL,CAST(DATEADD(day,-8,GETUTCDATE()) AS DATE),20,120,'Evening walk plus mobility.',GETUTCDATE()),
(3,2,CAST(DATEADD(day,-1,GETUTCDATE()) AS DATE),45,320,'Added a third set of squats.',GETUTCDATE()),
(3,2,CAST(DATEADD(day,-2,GETUTCDATE()) AS DATE),45,310,'Strong session.',GETUTCDATE()),
(3,3,CAST(DATEADD(day,-4,GETUTCDATE()) AS DATE),25,200,'Intervals: 1 brisk / 2 easy.',GETUTCDATE()),
(3,2,CAST(DATEADD(day,-6,GETUTCDATE()) AS DATE),40,290,'Split squats balance better.',GETUTCDATE()),
(3,3,CAST(DATEADD(day,-9,GETUTCDATE()) AS DATE),25,190,'Morning cardio.',GETUTCDATE()),
(3,2,CAST(DATEADD(day,-12,GETUTCDATE()) AS DATE),40,280,'Deload week, easy effort.',GETUTCDATE()),
(4,4,CAST(DATEADD(day,-2,GETUTCDATE()) AS DATE),20,90,'Hips feel looser.',GETUTCDATE()),
(4,4,CAST(DATEADD(day,-5,GETUTCDATE()) AS DATE),20,85,'Evening flow.',GETUTCDATE()),
(4,4,CAST(DATEADD(day,-9,GETUTCDATE()) AS DATE),18,80,'Short but consistent.',GETUTCDATE()),
(5,5,CAST(DATEADD(day,-1,GETUTCDATE()) AS DATE),35,260,'Step-ups plus march intervals.',GETUTCDATE()),
(5,5,CAST(DATEADD(day,-3,GETUTCDATE()) AS DATE),30,230,'High knees in short bursts.',GETUTCDATE()),
(5,5,CAST(DATEADD(day,-7,GETUTCDATE()) AS DATE),35,250,'Long walk counts too.',GETUTCDATE()),
(5,NULL,CAST(DATEADD(day,-11,GETUTCDATE()) AS DATE),25,180,'Freestyle cardio.',GETUTCDATE());
GO
/* Lesson progress: member2 some, member3 several, member4 some, member5 one */
INSERT INTO LessonProgress(UserID,LessonID,CompletedAt)
SELECT 2, LessonID, DATEADD(day,-2,GETUTCDATE()) FROM Lessons WHERE Title IN ('What Is Fitness, Really?','Setting a Realistic First Goal','Warming Up Well','Understanding Resistance Training','Proper Squat Technique')
UNION ALL SELECT 3, LessonID, DATEADD(day,-3,GETUTCDATE()) FROM Lessons WHERE Title IN ('What Is Fitness, Really?','Setting a Realistic First Goal','How Adaptation Works','Your First Two Weeks','Warming Up Well','Technique Checklist for Every Rep','Understanding Resistance Training','Proper Squat Technique','Push, Pull and Hinge Patterns','Progressive Training Principles','What Cardio Does for You','Pacing and the Talk Test')
UNION ALL SELECT 4, LessonID, DATEADD(day,-4,GETUTCDATE()) FROM Lessons WHERE Title IN ('What Is Fitness, Really?','Mobility Versus Flexibility','Hips That Sit Less','Happy Spine Routine','Shoulders and Posture','Warming Up Well')
UNION ALL SELECT 5, LessonID, DATEADD(day,-5,GETUTCDATE()) FROM Lessons WHERE Title IN ('What Is Fitness, Really?','What Cardio Does for You','Pacing and the Talk Test','Low-Impact Cardio Options')
UNION ALL SELECT 6, LessonID, DATEADD(day,-1,GETUTCDATE()) FROM Lessons WHERE Title IN ('What Is Fitness, Really?');
GO
/* Quiz attempts */
INSERT INTO QuizAttempts(QuizID,UserID,Score,MaxScore,[Percent],Passed,AttemptedAt) VALUES
((SELECT QuizID FROM Quizzes WHERE Title='Fitness Fundamentals Check'),2,5,7,71.4,1,DATEADD(day,-2,GETUTCDATE())),
((SELECT QuizID FROM Quizzes WHERE Title='Safety Essentials Check'),2,4,6,66.7,0,DATEADD(day,-1,GETUTCDATE())),
((SELECT QuizID FROM Quizzes WHERE Title='Fitness Fundamentals Check'),3,7,7,100,1,DATEADD(day,-3,GETUTCDATE())),
((SELECT QuizID FROM Quizzes WHERE Title='Strength Training Knowledge Check'),3,6,6,100,1,DATEADD(day,-2,GETUTCDATE())),
((SELECT QuizID FROM Quizzes WHERE Title='Cardio Knowledge Check'),3,5,6,83.3,1,DATEADD(day,-1,GETUTCDATE())),
((SELECT QuizID FROM Quizzes WHERE Title='Mobility and Flexibility Check'),4,5,6,83.3,1,DATEADD(day,-2,GETUTCDATE())),
((SELECT QuizID FROM Quizzes WHERE Title='Cardio Knowledge Check'),5,4,6,66.7,0,DATEADD(day,-3,GETUTCDATE())),
((SELECT QuizID FROM Quizzes WHERE Title='Fitness Fundamentals Check'),5,5,7,71.4,1,DATEADD(day,-1,GETUTCDATE()));
GO
/* Earned badges consistent with activity */
INSERT INTO UserBadges(UserID,BadgeID,EarnedAt)
SELECT 2, BadgeID, GETUTCDATE() FROM Badges WHERE Criteria IN ('FIRST_LESSON','FIRST_QUIZ','PLAN_BUILDER','FIRST_WORKOUT')
UNION ALL SELECT 3, BadgeID, GETUTCDATE() FROM Badges WHERE Criteria IN ('FIRST_LESSON','FIRST_QUIZ','QUIZ_MASTER','PLAN_BUILDER','FIRST_WORKOUT','CONSISTENT_5','JOURNEY')
UNION ALL SELECT 4, BadgeID, GETUTCDATE() FROM Badges WHERE Criteria IN ('FIRST_LESSON','FIRST_QUIZ','PLAN_BUILDER','FIRST_WORKOUT')
UNION ALL SELECT 5, BadgeID, GETUTCDATE() FROM Badges WHERE Criteria IN ('FIRST_LESSON','FIRST_QUIZ','PLAN_BUILDER','FIRST_WORKOUT');
GO
INSERT INTO Feedback(UserID,Name,Email,Subject,Message,IsRead,CreatedAt) VALUES
(2,'Ram Karki','member1@fitlearn.local','Loving the modules','The strength basics module finally made squats click for me. Thank you!',1,GETUTCDATE()),
(NULL,'Guest Visitor','guest@example.com','Question about plans','Can I create a workout plan without registering? Thanks!',0,GETUTCDATE()),
(NULL,'Riley Chen','riley@example.com','Video suggestion','A short video on warming up would be great.',0,GETUTCDATE());
GO
PRINT 'FitLearn seed complete.';
