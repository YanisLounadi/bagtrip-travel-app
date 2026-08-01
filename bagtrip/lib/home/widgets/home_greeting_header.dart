import 'package:bagtrip/design/app_colors.dart';
import 'package:bagtrip/design/tokens.dart';
import 'package:bagtrip/gen/fonts.gen.dart';
import 'package:flutter/material.dart';

/// Greeting block for the home header zone ([AppColors.homeHeaderBackgroundOf]).
class HomeGreetingHeader extends StatelessWidget {
  const HomeGreetingHeader({
    super.key,
    required this.greeting,
    required this.subtitle,
  });

  final String greeting;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          greeting,
          style: TextStyle(
            fontFamily: FontFamily.dMSerifDisplay,
            fontSize: 34,
            fontWeight: FontWeight.w400,
            color: AppColors.homeHeaderForegroundOf(brightness),
            height: 1.15,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: AppSpacing.space8),
        Text(
          subtitle,
          style: TextStyle(
            fontFamily: FontFamily.dMSans,
            fontSize: 16,
            color: AppColors.homeHeaderMutedOf(brightness),
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
