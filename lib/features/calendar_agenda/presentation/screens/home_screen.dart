import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/calendar_day.dart';
import '../widgets/event_card.dart';
import '../widgets/custom_bottom_nav_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedDayIndex = 2;
  int _navIndex = 0;

  final List<Map<String, dynamic>> _weekDays = [
    {
      'day': 'Mon',
      'num': '1',
      'colors': [Colors.blue],
    },
    {
      'day': 'Tue',
      'num': '2',
      'colors': [Colors.red],
    },
    {
      'day': 'Wed',
      'num': '3',
      'colors': [Colors.green, Colors.orange],
    },
    {'day': 'Thu', 'num': '4', 'colors': []},
    {
      'day': 'Fri',
      'num': '5',
      'colors': [Colors.purple],
    },
    {'day': 'Sat', 'num': '6', 'colors': []},
    {'day': 'Sun', 'num': '7', 'colors': []},
  ];

  final List<Map<String, dynamic>> _events = [
    {
      'time': '10:00-13:00',
      'title': 'Design new UX flow...',
      'subtitle': 'Start from screen 16',
      'color': Colors.blue,
    },
    {
      'time': '14:00-15:00',
      'title': 'Weekly standup meeting',
      'subtitle': 'Zoom call link',
      'color': Colors.red,
    },
    {
      'time': '16:30-18:00',
      'title': 'Review pull requests',
      'subtitle': 'GitHub repository',
      'color': Colors.green,
    },
    {
      'time': '19:00-20:30',
      'title': 'Gym session',
      'subtitle': 'Leg day workout',
      'color': Colors.orange,
    },
  ];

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
        title: Column(
          children: [
            Text(
              'September 2021',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '1 event today',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 12,
                  color: Colors.grey,
                ),
              ],
            ),
          ],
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
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(_weekDays.length, (index) {
                return CalendarDay(
                  dayName: _weekDays[index]['day'],
                  dayNumber: _weekDays[index]['num'],
                  isSelected: _selectedDayIndex == index,
                  eventColors: List<Color>.from(_weekDays[index]['colors']),
                  onTap: () => setState(() => _selectedDayIndex = index),
                );
              }),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Text(
                  'Schedule',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'View all',
                    style: TextStyle(color: theme.colorScheme.primary),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 80),
              itemCount: _events.length,
              itemBuilder: (context, index) {
                final event = _events[index];
                return EventCard(
                  time: event['time'],
                  title: event['title'],
                  subtitle: event['subtitle'],
                  categoryColor: event['color'],
                  onOptionsTap: () {},
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _navIndex,
        onTap: (index) => setState(() => _navIndex = index),
        onAddEvent: () => context.push('/add_event'),
      ),
    );
  }
}
