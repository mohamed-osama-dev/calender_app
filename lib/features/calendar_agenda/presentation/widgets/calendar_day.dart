import 'package:flutter/material.dart';

class CalendarDay extends StatelessWidget {
  final String dayName;
  final String dayNumber;
  final bool isSelected;
  final List<Color> eventColors;
  final VoidCallback onTap;

  const CalendarDay({
    super.key,
    required this.dayName,
    required this.dayNumber,
    required this.isSelected,
    required this.eventColors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            dayName,
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected
                  ? theme.colorScheme.primary
                  : Colors.transparent,
            ),
            child: Center(
              child: Text(
                dayNumber,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: isSelected ? Colors.white : Colors.black87,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: eventColors
                .take(3)
                .map(
                  (color) => Container(
                    width: 6,
                    height: 6,
                    margin: const EdgeInsets.symmetric(horizontal: 1),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: color,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
