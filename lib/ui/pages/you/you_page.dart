import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../config/regions.dart';
import '../../../models/reading_settings.dart';
import '../../../providers/settings/app_info_provider.dart';
import '../../../providers/settings/daily_check_provider.dart';
import '../../../providers/settings/reading_settings_provider.dart';
import '../../../providers/settings/region_provider.dart';
import '../../actions/export_flow.dart';
import '../../actions/import_flow.dart';
import '../../actions/settings_actions.dart';
import '../../theme/theme_provider.dart';
import '../../widgets/common/navigation/nav_bar_clearance.dart';
import '../../widgets/common/navigation/premium_app_bar.dart';
import '../../widgets/settings/credits_sheet.dart';
import '../../widgets/settings/sections/about_section.dart';
import '../../widgets/settings/sections/appearance_section.dart';
import '../../widgets/settings/sections/backup_section.dart';
import '../../widgets/settings/sections/new_episodes_section.dart';
import '../../widgets/settings/sections/reading_session_section.dart';
import '../../widgets/settings/sections/streaming_section.dart';
import '../../widgets/stats/stats_card.dart';

class YouPage extends ConsumerWidget {
  const YouPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    final dailyCheck = ref.watch(dailyCheckProvider).asData?.value ?? true;
    final reading =
        ref.watch(readingSettingsProvider).asData?.value ??
        const ReadingSettings();
    final region = ref.watch(regionProvider).asData?.value ?? defaultRegion;
    final version = ref.watch(appVersionProvider).asData?.value ?? '';

    return Scaffold(
      appBar: const PremiumAppBar(title: 'You'),
      body: ListView(
        padding: EdgeInsets.only(bottom: navBarClearance(context) + 8),
        children: [
          const StatsCard(),
          AppearanceSection(
            mode: mode,
            onModeChanged: (m) => ref.read(themeModeProvider.notifier).set(m),
          ),
          NewEpisodesSection(
            enabled: dailyCheck,
            onChanged: (v) => ref.read(dailyCheckProvider.notifier).set(v),
          ),
          ReadingSessionSection(
            settings: reading,
            onTap: () => editReadingTimes(context, ref),
          ),
          StreamingSection(
            region: region,
            onTap: () => editRegion(context, ref),
          ),
          BackupSection(
            onExport: () => exportBackupFlow(context, ref),
            onImport: () => importBackupFlow(context, ref),
          ),
          AboutSection(
            version: version,
            onShowCredits: () => showCreditsSheet(context),
          ),
        ],
      ),
    );
  }
}
