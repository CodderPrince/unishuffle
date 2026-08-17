import 'package:flutter/material.dart';
import '../models/student_model.dart';

class StudentListItem extends StatelessWidget {
  final Student item;
  final ValueChanged<bool?> onToggleAbsent;
  final VoidCallback onRemove;

  const StudentListItem({
    super.key,
    required this.item,
    required this.onToggleAbsent,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: item.isAbsent
              ? Colors.redAccent.withOpacity(0.3)
              : const Color(0xFF00B377).withOpacity(0.2),
          width: 1,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: CircleAvatar(
          backgroundColor: item.isAbsent
              ? Colors.grey.withOpacity(0.2)
              : const Color(0xFF00B377).withOpacity(0.12),
          child: Icon(
            item.isAbsent ? Icons.person_off_rounded : Icons.person_rounded,
            color: item.isAbsent ? Colors.grey : const Color(0xFF00B377),
          ),
        ),
        title: Text(
          item.name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            decoration: item.isAbsent ? TextDecoration.lineThrough : null,
            color: item.isAbsent ? Theme.of(context).disabledColor : null,
          ),
        ),
        subtitle: Text(
          "ID: ${item.id}",
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.outline,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
              onTap: () => onToggleAbsent(!item.isAbsent),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: item.isAbsent
                      ? Colors.redAccent.withOpacity(0.12)
                      : const Color(0xFF00B377).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  item.isAbsent ? "Absent" : "Active",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: item.isAbsent ? Colors.redAccent : const Color(0xFF00B377),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 4),
            IconButton(
              icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 22),
              onPressed: onRemove,
            ),
          ],
        ),
      ),
    );
  }
}