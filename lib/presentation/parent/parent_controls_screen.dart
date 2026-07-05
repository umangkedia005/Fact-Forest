import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../data/database/mock_database.dart';
import '../widgets/bubble_wrapper.dart';
import '../widgets/bubble_button.dart';

class ParentControlsScreen extends StatelessWidget {
  const ParentControlsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final db = Provider.of<MockDatabase>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Parental Dashboard ⚙️',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Manage your children\'s profiles, screen times, and safety filters below.',
              style: TextStyle(fontSize: 16, color: AppColors.darkGrey),
            ),
            const SizedBox(height: 24),
            Text(
              'Profiles & Time Limits',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 12),
            ...db.profiles.map((profile) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: BubbleWrapper(
                  backgroundColor: AppColors.white,
                  shadowColor: AppColors.charcoalBorder,
                  borderRadius: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundColor: AppColors.greyCard,
                            backgroundImage: AssetImage(profile.avatarAsset),
                          ),
                          const SizedBox(width: 16),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                profile.name,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.charcoalBorder,
                                ),
                              ),
                              Text(
                                '${profile.ageGroup} • Streak: ${profile.streakDays}🔥',
                                style: const TextStyle(
                                  color: AppColors.darkGrey,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Daily Limit:',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            '${profile.dailyLimitMinutes} Minutes',
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                              color: AppColors.spaceShadow,
                            ),
                          ),
                        ],
                      ),
                      Slider(
                        value: profile.dailyLimitMinutes.toDouble(),
                        min: 15,
                        max: 120,
                        divisions: 7,
                        activeColor: AppColors.space,
                        inactiveColor: AppColors.greyCard,
                        onChanged: (value) {
                          db.updateProfileLimit(profile.id, value.toInt());
                        },
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
            const SizedBox(height: 16),
            Text(
              'Global Filters & Storage',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 12),
            BubbleWrapper(
              backgroundColor: AppColors.white,
              shadowColor: AppColors.charcoalBorder,
              borderRadius: 20,
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text(
                      'COPPA Compliance Filter',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: const Text(
                      'No third-party trackers, no outgoing links, and anonymous progress storage.',
                      style: TextStyle(fontSize: 12),
                    ),
                    value: true,
                    activeColor: AppColors.biology,
                    onChanged: (v) {},
                  ),
                  const Divider(color: AppColors.charcoalBorder, height: 20, thickness: 1),
                  SwitchListTile(
                    title: const Text(
                      'Offline Caching (WiFi only)',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: const Text(
                      'Automatically download videos and slides over WiFi network.',
                      style: TextStyle(fontSize: 12),
                    ),
                    value: true,
                    activeColor: AppColors.biology,
                    onChanged: (v) {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            BubbleButton(
              text: '← Back to Forest',
              backgroundColor: AppColors.greyCard,
              shadowColor: AppColors.charcoalBorder,
              onPress: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
