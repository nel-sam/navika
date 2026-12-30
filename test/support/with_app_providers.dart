import 'package:material_ui/material_ui.dart';
import 'package:navika/services/config_service.dart';
import 'package:navika/state/config/config_notifier.dart';
import 'package:nrs_flutter_lib/auth/n_auth_notifier.dart';
import 'package:provider/provider.dart';

import 'fixed_config_service.dart';

/// Puts [app] below the config and login state, as NavikaApp does: above
/// the MaterialApp, so pushed pages see them too. Logged out by default.
Widget withAppProviders(Widget app,
        {Config config = const Config(enableAuth: false)}) =>
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) =>
              ConfigNotifier(configService: FixedConfigService(config))..load(),
        ),
        ChangeNotifierProvider(create: (_) => NAuthNotifier()..load()),
      ],
      child: app,
    );
