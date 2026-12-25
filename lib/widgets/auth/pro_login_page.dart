import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/auth/login_button.dart';
import 'package:nrs_flutter_lib/widgets/n_pro_login_page.dart';

/// Asks a logged-out user to sign in on the way to Pro, and says why: Pro
/// belongs to the account. They can also buy first; then, [purchased], the
/// page asks them to make an account to keep Pro.
class ProLoginPage extends StatelessWidget {
  const ProLoginPage({
    super.key,
    this.onLogin,
    this.onSkip,
    this.onBuyFirst,
    this.purchased = false,
  });

  final VoidCallback? onLogin;
  final VoidCallback? onSkip;
  final VoidCallback? onBuyFirst;

  /// Shown after buying Pro without an account.
  final bool purchased;

  @override
  Widget build(BuildContext context) {
    return NProLoginPage(
      banner: SvgPicture.asset(
        'assets/banners/home-cases-hero-kilim.svg',
        fit: BoxFit.cover,
      ),
      appName: 'Navika',
      title: N.t(purchased ? 'proAccountTitle' : 'proLoginTitle'),
      details: N.t(purchased ? 'proAccountDetails' : 'proLoginDetails'),
      benefits: [
        if (!purchased) ...[
          N.t('proBenefitCases'),
          N.t('proBenefitBackup'),
          N.t('proBenefitNoAds'),
        ],
      ],
      otherLabel: purchased ? null : N.t('proBuyFirst'),
      onOther: onBuyFirst,
      loginButton: LoginButton(onLogin: onLogin),
      skipLabel: N.t('notNow'),
      onSkip: onSkip,
    );
  }
}
