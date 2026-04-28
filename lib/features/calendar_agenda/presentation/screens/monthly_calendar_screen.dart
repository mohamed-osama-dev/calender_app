import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/event_list_card.dart';

class MonthlyCalendarScreen extends StatefulWidget {
  const MonthlyCalendarScreen({super.key});

  @override
  State<MonthlyCalendarScreen> createState() => _MonthlyCalendarScreenState();
}

class _MonthlyCalendarScreenState extends State<MonthlyCalendarScreen> {
  int _selectedDayIndex = 13;
  final int _currentMonth = 9;
  final int _currentYear = 2021;

  final List<int> _daysInMonth = List.generate(30, (i) => i + 1);

  final Map<int, List<Color>> _dayEvents = {
    1: [Colors.blue],
    2: [Colors.red],
    3: [Colors.green, Colors.orange],
    5: [Colors.purple],
    8: [Colors.blue, Colors.pink],
    10: [Colors.red],
    14: [Colors.green],
    15: [Colors.blue],
    17: [Colors.orange, Colors.purple],
    20: [Colors.red],
    22: [Colors.blue, Colors.green],
    25: [Colors.purple],
    28: [Colors.orange],
  };

  final List<Map<String, dynamic>> _selectedDayEvents = [
    {
      'time': '10:00-13:00',
      'title': 'Design new UX flow',
      'location': 'Office',
      'color': Colors.blue,
      'tag': 'WORK',
    },
    {
      'time': '14:00-15:00',
      'title': 'Weekly standup meeting',
      'location': 'Zoom',
      'color': Colors.green,
      'tag': 'MEETING',
    },
  ];

  String get _selectedDayName {
    final day = _selectedDayIndex % 7;
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[day];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {},
        ),
        title: Text(
          '$_currentMonth / $_currentYear',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: ['S', 'M', 'T', 'W', 'T', 'F', 'S']
                      .map(
                        (day) => SizedBox(
                          width: 40,
                          child: Center(
                            child: Text(
                              day,
                              style: TextStyle(
                                color: Colors.grey[500],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 8),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    childAspectRatio: 1,
                  ),
                  itemCount: _daysInMonth.length + 2,
                  itemBuilder: (context, index) {
                    if (index < 1) {
                      return const SizedBox();
                    }
                    final day = index;
                    if (day > 30) {
                      return const SizedBox();
                    }
                    final isSelected = _selectedDayIndex == day;
                    final hasEvents = _dayEvents.containsKey(day);
                    final eventColors = _dayEvents[day] ?? [];

                    return GestureDetector(
                      onTap: () => setState(() => _selectedDayIndex = day),
                      child: Container(
                        margin: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? theme.colorScheme.primary
                              : Colors.transparent,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '$day',
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : Colors.black87,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                            if (hasEvents)
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: eventColors
                                    .take(3)
                                    .map(
                                      (c) => Container(
                                        width: 4,
                                        height: 4,
                                        margin: const EdgeInsets.all(1),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: isSelected ? Colors.white : c,
                                        ),
                                      ),
                                    )
                                    .toList(),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Text(
                  '$_selectedDayName, Sep $_selectedDayIndex',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () => context.push('/add_event'),
                  icon: Icon(
                    Icons.add,
                    size: 18,
                    color: theme.colorScheme.primary,
                  ),
                  label: Text(
                    'ADD EVENT',
                    style: TextStyle(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 80),
              itemCount: _selectedDayEvents.length,
              itemBuilder: (context, index) {
                final event = _selectedDayEvents[index];
                return EventListCard(
                  time: event['time'],
                  title: event['title'],
                  location: event['location'],
                  categoryColor: event['color'],
                  statusTag: event['tag'],
                  onTap: () {},
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: Container(
        height: 60,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Icon(Icons.calendar_today, color: theme.colorScheme.primary),
            Icon(Icons.access_time, color: Colors.grey),
            const SizedBox(width: 48),
            Icon(Icons.notifications, color: Colors.grey),
            Icon(Icons.person, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
