import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/cards/language_option_card.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/data/repositories/auth_repository.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/auth/bloc/auth_event.dart';
import 'package:my_new_app/features/auth/bloc/auth_state.dart';

class LanguagePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final languages = Get.find<AuthRepository>().getLanguages();

    return NaariPageScaffold(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                'assets/images/naari-wordmark.png',
                height: 36,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 20),
              const NaariEyebrow('Language · भाषा · மொழி'),
              const SizedBox(height: 12),
              Text('Choose your language', style: NaariTypography.display()),
              const SizedBox(height: 12),
              Text(
                'English today. More languages soon.',
                style: NaariTypography.body(),
              ),
              const SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: languages.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  mainAxisExtent: 68,
                ),
                itemBuilder: (context, index) {
                  final lang = languages[index];
                  return LanguageOptionCard(
                    option: lang,
                    selected: state.language == lang.name,
                    onTap: () => context.read<AuthBloc>().add(
                      AuthLanguageSelected(lang.name),
                    ),
                  );
                },
              ),
              const Spacer(),
              NaariButton(
                label: 'Continue in ${state.language}',
                fullWidth: true,
                trailingIcon: LucideIcons.chevronRight,
                onPressed: () =>
                    unawaited(Get.offNamed<void>(AppRoutes.splash)),
              ),
            ],
          );
        },
      ),
    );
  }
}
