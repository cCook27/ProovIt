import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_env.dart';
import '../../../core/theme/app_theme_colors.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final AppThemeColors colors =
        theme.extension<AppThemeColors>() ?? AppThemeColors.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('ProovIt')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Flutter foundation ready.',
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: colors.primaryTeal,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'This starter includes routing, Riverpod, Dio, local storage, '
                'secure storage, logging, and environment configuration.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colors.foregroundMuted,
                ),
              ),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('App Name', style: theme.textTheme.labelLarge),
                      const SizedBox(height: 6),
                      Text(AppEnv.appName),
                      const SizedBox(height: 16),
                      Text(
                        'API Base URL',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colors.accentSteelBlue,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(AppEnv.apiBaseUrl),
                      const SizedBox(height: 16),
                      Text(
                        'Primary Accent Preview',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colors.accentGold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Use this gold for standout value numbers and key stats.',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
