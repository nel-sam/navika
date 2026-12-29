import 'package:material_ui/material_ui.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/auth/login_button.dart';
import 'package:navika/widgets/auth/pro_pages.dart';
import 'package:nrs_flutter_lib/widgets/n_account_section.dart';
import 'package:nrs_flutter_lib/widgets/n_account_section_labels.dart';

/// Navika's account on the Settings page: the login button and, while
/// logged in, clearing the progress and deleting the account.
class AccountSection extends StatelessWidget {
  const AccountSection({super.key});

  @override
  Widget build(BuildContext context) {
    return NAccountSection(
      loginButton: const LoginButton(),
      proPages: proPages,
      labels: NAccountSectionLabels(
        clearProgress: N.t('clearProgress'),
        clearProgressMessage: N.t('clearProgressMessage'),
        deleteAccount: N.t('deleteAccount'),
        deleteAccountMessage: N.t('deleteAccountMessage'),
        deleteAccountFinalMessage: N.t('deleteAccountFinalMessage'),
        cancel: N.t('cancel'),
        failed: N.t('accountActionFailed'),
        getPro: N.t('getPro'),
        proActive: N.t('proActive'),
        loginBackupHint: N.t('loginBackupHint'),
      ),
    );
  }
}
