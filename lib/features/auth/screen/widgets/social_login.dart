/// Social Login widget
import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/social_login_button.dart';
import 'package:foodies/core/theme/app_dimensions.dart';

class SocialLogin extends StatelessWidget {
  final VoidCallback? onGoogleTap;
  final VoidCallback? onFacebookTap;
  final VoidCallback? onAppleTap;
  
  const SocialLogin({
    super.key,
    this.onGoogleTap,
    this.onFacebookTap,
    this.onAppleTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Divider(
                thickness: 2,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.sm),
              child: Text(
                'Or sign in with',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            Expanded(
              child: Divider(
                thickness: 2,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SocialLoginButton(
              iconPath: 'images/google.png',
              onTap: onGoogleTap,
            ),
            SocialLoginButton(
              iconPath: 'images/Facebook.png',
              onTap: onFacebookTap,
            ),
            SocialLoginButton(
              iconPath: 'images/apple.png',
              onTap: onAppleTap,
            ),
          ],
        ),
      ],
    );
  }
}
