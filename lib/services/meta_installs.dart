import 'package:game_kit/game_kit.dart';
import 'package:game_kit_meta_installs/game_kit_meta_installs.dart';

/// Yalla's Meta app id. Public, not a secret. Empty until the Meta app
/// exists: the Facebook SDK then stays asleep.
const String kMetaAppId = '';

/// Tells Meta about new installs, so Facebook and Instagram ads can be
/// measured. Call just before `GameKit.initialize`, and
/// `GameKitMetaInstalls.recheck` after it.
///
/// Sends nothing until Remote Config `meta_app_events_enabled` is on, the
/// build has `--dart-define=META_CLIENT_TOKEN=...`, and the player's own
/// answers allow it. All rules: the kit's docs/INSTALL_TRACKING.md.
void startMetaInstalls() => GameKitMetaInstalls.start(
  MetaInstallsConfig(
    appId: kMetaAppId,
    isEnabled: () =>
        GameKit.remoteConfig?.getBool(
          MetaInstallsConfig.remoteConfigKey,
          defaultValue: false,
        ) ??
        false,
  ),
);
