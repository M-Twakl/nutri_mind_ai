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
  static const String logoutConfirmTitle = 'Log Out';
  static const String logoutConfirmBody =
      'Are you sure you want to log out of NutriMind AI?';
  static const String supportAndFaq = 'Support & FAQ';

  // Home
  static const String goodMorning = 'Good Morning';
  static const String goodAfternoon = 'Good Afternoon';
  static const String goodEvening = 'Good Evening';
  static const String reachGoalsToday = "Let's reach your goals today.";
  static const String todaysProgress = "Today's Progress";
  static const String scanFood = 'Scan Food';
}
