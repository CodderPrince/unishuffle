import 'package:flutter/material.dart';
import '../models/group_model.dart';

class GroupTileItem extends StatelessWidget {
  final Group group;

  const GroupTileItem({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(
            "Group ${group.groupNumber} (${group.members.length} Members)",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            "Topic: ${group.topic?.title ?? 'No Topic Assigned'}",
            style: TextStyle(
              fontSize: 13,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          children: [
            const Divider(height: 1),
            ...group.members.map((m) => ListTile(
              dense: true,
              title: Text(m.name, style: const TextStyle(fontWeight: FontWeight.w500)),
              leading: Text(
                m.id,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            )),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}