import 'package:material_ui/material_ui.dart';
import 'package:navika/state/config/config_notifier.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:nrs_flutter_lib/widgets/n_login_button.dart';
import 'package:provider/provider.dart';

/// Navika's login button: loads the config again for the user who logged
/// in or out, since the API can answer differently per user.
class LoginButton extends StatelessWidget {
  const LoginButton({super.key, this.onLogin});

  final VoidCallback? onLogin;

  @override
  Widget build(BuildContext context) {
    final config = context.read<ConfigNotifier>();
    return NLoginButton(
      loginLabel: N.t('login'),
      logoutLabel: N.t('logout'),
      loginFailedMessage: N.t('loginFailed'),
      onLogin: () async {
        await config.load();
        onLogin?.call();
      },
      onLogout: config.load,
    );
  }
}
