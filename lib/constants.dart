import 'package:material_ui/material_ui.dart';
import 'package:nrs_flutter_lib/auth/n_auth_config.dart';
import 'package:nrs_flutter_lib/pro/n_pro_config.dart';
import 'package:nrs_flutter_lib/update/n_store_listing.dart';

const String APP_NAME = 'navika';
const String BUFFER_CHARS = '-';

/// Sent to the API config, which returns this app's study tuning.
const String CONFIG_APP_ID = 'navika';

/// Uses Clerk's development instance instead of production, to go with a
/// local API (its appsettings.Development.json trusts that instance):
/// flutter run --dart-define=CLERK_DEV=true --dart-define=LANG_COACH_API_HOST=http://localhost:5030
const bool CLERK_DEV = bool.fromEnvironment('CLERK_DEV');

/// navika's OAuth application in Clerk (public client, PKCE).
const AUTH_CONFIG = CLERK_DEV
    ? NAuthConfig(
        app: 'navika',
        clientId: 'NUWZCeFfJ0gkVkdy',
        redirectUrl: 'navika://auth/',
        discoveryUrl:
            'https://usable-toucan-5530.clerk.accounts.dev/.well-known/openid-configuration',
      )
    : NAuthConfig(
        app: 'navika',
        clientId: 'LvqKLkTy9CwVOizJ',
        redirectUrl: 'navika://auth/',
        discoveryUrl:
            'https://clerk.nelsonsamayoa.com/.well-known/openid-configuration',
      );

// Override with: flutter run --dart-define=LANG_COACH_API_HOST=http://localhost:5030
const String LANG_COACH_API_HOST = String.fromEnvironment(
  'LANG_COACH_API_HOST',
  defaultValue:
      'https://nrsdev-langapp-api-e9emahf0cefuaegm.westeurope-01.azurewebsites.net/',
);

const CARD_PADDING = 10.0;
const EdgeInsets EXERCISE_LIST_PADDING = const EdgeInsets.only(bottom: 10);

const FEMININE_ICON = Icons.female;

const MASCULINE_ICON = Icons.male;

const MAX_BATCH_COUNT = 20;
const MAX_SCREEN_WIDTH = 700.0;

const NEUTER_ICON = Icons.hide_source_outlined;
const PLURAL_ICON = Icons.widgets_outlined;

const RECOMMENDED_VIDEO_AKU = 'https://www.youtube.com/watch?v=MaDzMpCP34A';
const RECOMMENDED_VIDEO_CYRILLIC = '';

const RECOMMENDED_VIDEO_INST = 'https://www.youtube.com/watch?v=sOX2Z70g73Q';
const RECOMMENDED_VIDEO_LOK = 'https://www.youtube.com/watch?v=w1g5IV6cbY8';
const RECOMMENDED_VIDEO_NOM = 'https://www.youtube.com/watch?v=Vj6nT2UTfH0';
const RECOMMENDED_VIDEO_PAST_SIMPLE =
    'https://www.youtube.com/watch?v=9m4sMQ_qnjs';
const RECOMMENDED_VIDEO_PRESENT_SIMPLE =
    'https://www.youtube.com/watch?v=9m4sMQ_qnjs';
const RECOMMENDED_VIDEO_VOK = '';
const SINGULAR_ICON = Icons.looks_one_outlined;

/// RevenueCat's public SDK keys for this app (Project settings, API keys).
/// Empty until RevenueCat is set up: Pro then can't be bought here.
const PRO_CONFIG = NProConfig(
  appleApiKey: 'appl_KCDQXOrwLImzxOnAyvAJObvUpdD',
  googleApiKey: 'goog_QlZijzQvrfChWIareBaPoscaxsK',
);

/// Where the update page sends people.
const STORE_LISTING = NStoreListing(
  appStoreId: '1571438236',
  androidPackage: 'com.nrsdev.navika',
);
