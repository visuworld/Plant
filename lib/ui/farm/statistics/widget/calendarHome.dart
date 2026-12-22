import 'package:farmassist/ui/farm/statistics/utils/getEvents.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late DateTime _selectedDay;
  late DateTime _focusedMonth;
  late Map<DateTime, List<Map<String, dynamic>>> _events;
  List<Map<String, dynamic>> _selectedEvents = [];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedDay = DateTime(now.year, now.month, now.day);
    _focusedMonth = DateTime(now.year, now.month, 1);
    _events = getHarvestEvents();
    _selectedEvents = _eventsForDay(_selectedDay);
  }

  List<Map<String, dynamic>> _eventsForDay(DateTime day) {
    final normalized = DateTime(day.year, day.month, day.day);
    return _events[normalized] ?? [];
  }

  void _handleNewDate(DateTime date) {
    setState(() {
      _selectedDay = date;
      _selectedEvents = _eventsForDay(date);
    });
  }

  @override
  Widget build(BuildContext context) {
    final daysInMonth =
        DateUtils.getDaysInMonth(_focusedMonth.year, _focusedMonth.month);
    final firstWeekday = _focusedMonth.weekday; // 1 = Mon .. 7 = Sun
    final leadingEmpty = firstWeekday - 1;
    final totalCells = leadingEmpty + daysInMonth;

    return Column(
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: () {
                setState(() {
                  _focusedMonth =
                      DateTime(_focusedMonth.year, _focusedMonth.month - 1, 1);
                });
              },
            ),
            Text(
              DateFormat('MMMM yyyy').format(_focusedMonth),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: () {
                setState(() {
                  _focusedMonth =
                      DateTime(_focusedMonth.year, _focusedMonth.month + 1, 1);
                });
              },
            ),
          ],
        ),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text('Mon', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 11)),
            Text('Tue', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 11)),
            Text('Wed', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 11)),
            Text('Thu', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 11)),
            Text('Fri', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 11)),
            Text('Sat', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 11)),
            Text('Sun', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 11)),
          ],
        ),
        const SizedBox(height: 6),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            childAspectRatio: 1.2,
          ),
          itemCount: totalCells,
          itemBuilder: (context, index) {
            if (index < leadingEmpty) return const SizedBox.shrink();
            final dayNum = index - leadingEmpty + 1;
            final date =
                DateTime(_focusedMonth.year, _focusedMonth.month, dayNum);
            final dayEvents = _eventsForDay(date);
            final isSelected = date == _selectedDay;
            final isToday = DateUtils.isSameDay(date, DateTime.now());

            return GestureDetector(
              onTap: () => _handleNewDate(date),
              child: Container(
                margin: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.green
                      : isToday
                          ? Colors.blueGrey.withOpacity(0.2)
                          : null,
                  shape: BoxShape.circle,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$dayNum',
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black87,
                        fontWeight:
                            isSelected || isToday ? FontWeight.bold : null,
                      ),
                    ),
                    if (dayEvents.isNotEmpty)
                      Container(
                        width: 6,
                        height: 6,
                        margin: const EdgeInsets.only(top: 2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: dayEvents.every((e) => e['isDone'] == true)
                              ? Colors.green
                              : Colors.orange,
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
        const Divider(),
        if (_selectedEvents.isEmpty)
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text('No harvest events for selected date'),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _selectedEvents.length,
            itemBuilder: (BuildContext context, int index) => Container(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(width: 1.5, color: Colors.black12),
                ),
              ),
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: ListTile(
                leading: Icon(
                  _selectedEvents[index]['isDone'] == true
                      ? Icons.check_circle
                      : Icons.schedule,
                  color: _selectedEvents[index]['isDone'] == true
                      ? Colors.green
                      : Colors.orange,
                ),
                title: Text(_selectedEvents[index]['name'].toString()),
              ),
            ),
          ),
      ],
    );
  }
}
