import 'package:expense_tracker/cubits/locale_cubit.dart';
import 'package:expense_tracker/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, Locale?>(
      builder: (context, locale) {
        if (locale == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final l10n = AppLocalizations.of(context)!;

        return Scaffold(
          appBar: AppBar(title: Text(l10n.settings)),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                l10n.language,
                style: Theme.of(context).textTheme.titleLarge,
              ),

              const SizedBox(height: 12),

              RadioGroup<String>(
                groupValue: locale.languageCode,
                onChanged: (value) {
                  if (value != null) {
                    context.read<LocaleCubit>().changeLocale(value);
                  }
                },
                child: Column(
                  children: [
                    RadioListTile<String>(
                      title: Text(l10n.arabic),
                      value: 'ar',
                    ),

                    RadioListTile<String>(
                      title: Text(l10n.english),
                      value: 'en',
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
