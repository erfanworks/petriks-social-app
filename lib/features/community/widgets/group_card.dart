import 'package:petriks_flutter_app/features/community/cubit/community_detail_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/shared/widget/GroupCard/group_card.dart';

class GroupCard extends StatelessWidget {
  final GroupItem item;
  final VoidCallback onTap;

  const GroupCard({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AppGroupCard(
      image: item.image,
      name: item.name,
      memberCount: item.memberCount,
      onTap: onTap,
    );
  }
}
