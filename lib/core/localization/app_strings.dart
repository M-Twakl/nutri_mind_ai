/// Centralized application strings to simplify future localization (l10n / ARB).
class AppStrings {
  AppStrings._();

  // App
  static const String appName = 'NutriMind AI';
  static const String appTagline = 'Your AI Nutrition Assistant';

  // Common
  static const String cancel = 'Cancel';
  static const String send = 'Send';
  static const String returnLabel = 'Return';
  static const String logOut = 'Log Out';
  static const String logIn = 'Log In';
  static const String createAccount = 'Create Account';

  // Auth - Login
  static const String welcomeBack = 'Welcome back!';
  static const String loginSubtitle = 'Log in to continue your nutrition journey.';
  static const String emailAddress = 'Email Address';
  static const String enterEmail = 'Enter your email';
  static const String password = 'Password';
  static const String enterPassword = 'Enter your password';
  static const String forgotPassword = 'Forgot Password?';
  static const String orContinueWith = 'OR CONTINUE WITH';
  static const String newHere = 'New here?';

  // Auth - Forgot Password Dialog
  static const String resetPasswordTitle = 'Reset Password';
  static const String resetPasswordSubtitle =
      'Enter your email address and we will send you a link to reset your password.';
  static const String sendResetLink = 'Send Reset Link';
  static const String resetPasswordSuccess =
      'Password reset link sent! Check your email inbox.';

  // Auth - Register
  static const String registerSubtitle = 'Start your personalized wellness journey.';
  static const String fullName = 'Full Name';
  static const String fullNameHint = 'John Doe';
  static const String email = 'Email';
  static const String emailHint = 'john@example.com';
  static const String passwordHint = '••••••••';
  static const String confirmPassword = 'Confirm Password';
  static const String iAgreeToThe = 'I agree to the ';
  static const String termsAndConditions = 'Terms and Conditions';
  static const String alreadyHaveAccount = 'Already have an account?';
  static const String acceptTermsPrompt = 'Please accept the Terms and Conditions';

  // Auth - Validation
  static const String fullNameRequired = 'Full name is required';
  static const String emailRequired = 'Email is required';
  static const String enterValidEmail = 'Enter a valid email address';
  static const String passwordRequired = 'Password is required';
  static const String passwordMinLength = 'Password must be at least 8 characters';
  static const String passwordsDoNotMatch = 'Passwords do not match';

  // Auth - Errors
  static const String authGenericError = 'Authentication failed. Please try again.';
  static const String authInvalidCredentials = 'Invalid email or password.';
  static const String authUserDisabled = 'This account has been disabled.';
  static const String authEmailInUse = 'An account already exists with this email.';
  static const String authWeakPassword = 'Password is too weak.';
  static const String authTooManyRequests =
      'Too many attempts. Please wait a moment and try again.';
  static const String authNetworkError =
      'Network error. Please check your connection.';
  static const String authCanceled = 'Sign in was canceled.';
  static const String resetPasswordFailed = 'Failed to send password reset email.';

  // Navigation
  static const String navHome = 'Home';
  static const String navAiChat = 'AI Chat';
  static const String navChallenges = 'Challenges';
  static const String navProfile = 'Profile';

  // Settings
  static const String settingsTitle = 'Settings';
  static const String displaySection = 'Display';
  static const String lightMode = 'Light Mode';
  static const String lightModeSubtitle = 'Switch to the Wellness-First light theme';
  static const String accountSection = 'Account';
  static const String editProfile = 'Edit Profile';
  static const String changePassword = 'Change Password';
  static const String changePasswordSubtitle =
      'Enter your current password and choose a new password.';
  static const String currentPassword = 'Current Password';
  static const String newPassword = 'New Password';
  static const String passwordUpdated = 'Password updated successfully!';
  static const String passwordChangeUnavailable =
      'Password change is only available for email/password accounts.';
  static const String logoutConfirmTitle = 'Log Out';
  static const String logoutConfirmBody =
      'Are you sure you want to log out of NutriMind AI?';
  static const String supportAndFaq = 'Support & FAQ';

  // Home
  static const String goodMorning = 'Good Morning';
  static const String goodAfternoon = 'Good Afternoon';
  static const String goodEvening = 'Good Evening';
  static const String fallbackUserName = 'there';
  static const String reachGoalsToday = "Let's reach your goals today.";
  static const String todaysProgress = "Today's Progress";
  static const String scanFood = 'Scan Food';
  static const String insightOfTheDay = 'Insight of the Day';
  static const String todaysMeals = "Today's Meals";
  static const String noMealsLogged =
      'No meals logged yet today. Scan a meal or add one manually!';
  static const String addMeal = 'Add Meal';
  static const String mealName = 'Meal Name';
  static const String mealNameHint = 'e.g., Grilled Chicken Salad';
  static const String caloriesLabel = 'Calories (kcal)';
  static const String proteinLabel = 'Protein (g)';
  static const String carbsLabel = 'Carbs (g)';
  static const String fatLabel = 'Fat (g)';
  static const String saveMeal = 'Save Meal';
  static const String mealLoggedSuccess = 'Meal logged to today’s tracker!';
  static const String mealDeleted = 'Meal removed.';
  static const String weeklyChallenge = 'Weekly Challenge';
  static const String xpProgress = 'XP Progress';

  // Macro Tips
  static const String tipLogFirstMeal =
      'Start your day strong! Log or scan your first meal to track calories and macros.';
  static const String tipOverCalories =
      'You have reached your daily calorie target. Focus on hydration and light greens for the rest of the day.';
  static const String tipNeedProtein =
      'You are behind on protein today. A handful of almonds, Greek yogurt, or a protein shake will help you hit your goal.';
  static const String tipNeedCarbs =
      'Your energy reserves are low—consider complex carbs like oats, quinoa, or fruit.';
  static const String tipBalanced =
      'Great balance today! Keep hydrating and stay consistent with your macro goals.';

  // Chat & Scanner
  static const String messageHint = 'Message NutriMind...';
  static const String scanMealPrompt = 'Scan my meal and estimate the macros.';
  static const String confirmAndLogMeal = 'Confirm & Log Meal';
  static const String mealAlreadyLogged = 'Logged';
  static const String cameraPermissionError =
      'Camera access is unavailable. Please grant camera permission in settings.';
  static const String voiceUnavailable =
      'Speech recognition is unavailable on this device.';
  static const String listeningHint = 'Listening...';

  // Challenges
  static const String myChallenges = 'My Challenges';
  static const String communityTab = 'Community';
  static const String activeChallenges = 'Active Challenges';
  static const String communityChallenges = 'Community Challenges';
  static const String joinChallenge = 'Join Challenge';
  static const String leaveChallenge = 'Leave';
  static const String logProgress = '+1 Progress';
  static const String completedLabel = 'Completed';
  static const String noJoinedChallenges =
      'You have not joined any challenges yet. Switch to the Community tab to join one!';

  // Search & Notifications
  static const String searchHint = 'Search meals or challenges...';
  static const String noSearchResults = 'No matching meals or challenges found.';
  static const String notificationsTitle = 'Notifications';
  static const String noNotifications =
      'You are all caught up! Log meals and join challenges to see updates here.';

  // Profile, Goals, Measurements, Preferences & FAQ
  static const String saveChanges = 'Save Changes';
  static const String profileUpdated = 'Profile updated!';
  static const String goalsTitle = 'Nutrition Goals';
  static const String goalsUpdated = 'Daily targets updated!';
  static const String measurementsTitle = 'Body Measurements';
  static const String weightKg = 'Weight (kg)';
  static const String heightCm = 'Height (cm)';
  static const String ageLabel = 'Age';
  static const String activityLevel = 'Activity Level';
  static const String measurementsUpdated = 'Measurements saved!';
  static const String preferencesTitle = 'Dietary Preferences';
  static const String dietType = 'Diet Style';
  static const String allergiesLabel = 'Allergies / Restrictions';
  static const String allergiesHint = 'e.g., Peanuts, Lactose';
  static const String preferencesUpdated = 'Preferences saved!';
  static const String faqTitle = 'Support & FAQ';
}
