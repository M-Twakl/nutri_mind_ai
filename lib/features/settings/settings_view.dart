import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nutri_mind_ai/core/helpers/theme/theme_cubit.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/profile/profile_sheets.dart';


class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colorScheme.onSurface),
          onPressed: () => context.pop(),
        ),
        title: Text(
          AppStrings.settingsTitle,
          style: theme.textTheme.titleLarge?.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
      ),
      body: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          // Determine if we are currently in light mode
          final isLight = themeMode == ThemeMode.light;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Display Section
              Text(
                AppStrings.displaySection,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Card(
                margin: EdgeInsets.zero,
                child: SwitchListTile(
                  title: Text(
                    AppStrings.lightMode,
                    style: theme.textTheme.bodyLarge,
                  ),
                  subtitle: Text(
                    AppStrings.lightModeSubtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  value: isLight,
                  activeColor: colorScheme.primary,
                  secondary: Icon(
                    isLight ? Icons.light_mode : Icons.dark_mode,
                    color: isLight ? colorScheme.primary : colorScheme.onSurfaceVariant,
                  ),
                  onChanged: (bool value) {
                    // Call the toggle method we created in ThemeCubit
                    context.read<ThemeCubit>().toggleTheme(value);
                  },
                ),
              ),

              const SizedBox(height: 24),

              // Account Section Placeholder
              Text(
                AppStrings.accountSection,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Card(
                margin: EdgeInsets.zero,
                child: Column(
                  children: [
                    Material(
                      color: Colors.transparent,
                      child: ListTile(
                        leading: Icon(Icons.person_outline, color: colorScheme.onSurface),
                        title: Text(AppStrings.editProfile, style: theme.textTheme.bodyLarge),
                        trailing: Icon(Icons.chevron_right, color: colorScheme.onSurfaceVariant),
                        onTap: () => showEditProfileSheet(context),
                      ),
                    ),
                    const SizedBox(height: 5,),
                    Material(
                      color: Colors.transparent,
                      child: ListTile(
                        leading: Icon(Icons.logout, color: colorScheme.error),
                        title: Text(
                            AppStrings.logOut,
                            style: theme.textTheme.bodyLarge?.copyWith(color: colorScheme.error)
                        ),
                        onTap: () {
                          context.read<AuthSessionCubit>().logOut();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}