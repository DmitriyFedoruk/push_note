import 'package:dynamic_app_icon_flutter_plus/dynamic_app_icon_flutter_plus.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:push_note/const/images.dart';
import 'package:push_note/gen/strings.g.dart';
import 'package:push_note/presentation/widgets/settings/tap_sector.dart';
import 'package:push_note/presentation/widgets/universal_cluster.dart';
import 'package:push_note/presentation/widgets/universal_title.dart';

class AppIconCluster extends StatelessWidget {
  const AppIconCluster({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return Column(
      children: [
        UniversalTitle(icon: AppIcons.appIcon, title: t.appIcon),
        const UniversalCluster(
          padding: 14,
          child: _OptionsList(),
        ),
      ],
    );
  }
}

class _OptionsList extends StatelessWidget {
  const _OptionsList();

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      padding: const EdgeInsets.all(0),
      children: [
        const _Image(AppImages.logo, iconName: null),
        const _Image(AppImages.logo1, iconName: 'first'),
        const _Image(AppImages.logo2, iconName: 'second'),
        const _Image(AppImages.logo3, iconName: 'third'),
      ],
    );
  }
}

class _Image extends StatelessWidget {
  final String image;
  final String? iconName;

  const _Image(this.image, {required this.iconName});

  @override
  Widget build(BuildContext context) {
    return TapSector(
      onTap: () async {
        await DynamicAppIconFlutterPlus.setAlternateIconName(iconName);
      },
      child: Image.asset(
        image,
        width: 100,
        height: 100,
      ),
    );
  }
}
