import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/city_search_dropdown.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_text_field.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/auth/bloc/auth_event.dart';
import 'package:my_new_app/features/auth/bloc/auth_state.dart';

class NamePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return NaariPageScaffold(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
      resizeToAvoidBottomInset: true,
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                'assets/images/naari-wordmark.png',
                height: 32,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 20),
              Text('Tell us your name', style: NaariTypography.display()),
              const SizedBox(height: 16),
              Text(
                'How producers will call you.',
                style: NaariTypography.body(),
              ),
              const SizedBox(height: 20),
              NaariTextField(
                label: 'Your name',
                hintText: 'e.g. Priya',
                value: state.name,
                fontSize: 17,
                onChanged: (v) =>
                    context.read<AuthBloc>().add(AuthNameChanged(v)),
              ),
              const SizedBox(height: 18),
              CitySearchDropdown(
                label: 'Your city',
                hintText: 'e.g. Indore',
                value: state.city,
                onChanged: (v) =>
                    context.read<AuthBloc>().add(AuthCityChanged(v)),
                onSelected: (city) => context.read<AuthBloc>().add(
                  AuthCityChanged(
                    city.cityName,
                    latitude: city.latitude,
                    longitude: city.longitude,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              NaariTextField(
                label: 'Phone number',
                value: state.phone,
                isMono: true,
                fontSize: 17,
                keyboardType: TextInputType.phone,
                onChanged: (v) =>
                    context.read<AuthBloc>().add(AuthPhoneChanged(v)),
                helperText: "We'll send a 6-digit code to this number.",
              ),
              const Spacer(),
              NaariButton(
                label: 'Send code',
                fullWidth: true,
                trailingIcon: LucideIcons.chevronRight,
                onPressed: () {
                  context.read<AuthBloc>().add(const AuthOtpResent());
                  unawaited(Get.toNamed<void>(AppRoutes.otp));
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
