import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
class DataPage extends StatefulWidget {
  const DataPage({super.key});
  @override
  State<DataPage> createState() => _DataPageState();
}
class _DataPageState extends State<DataPage> {
  late DateTime _selectedDay;
  late Map<DateTime, List<String>> _events;

  @override
  void initState() {
    super.initState();
    _selectedDay = DateTime.now();
    _events = {};
    _loadEvents();
  }

  Future<void> _loadEvents() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? eventsString = prefs.getString('events');
    if (eventsString != null) {
      Map<String, dynamic> decodedEvents = json.decode(eventsString);
      decodedEvents.forEach((key, value) {
        _events[DateTime.parse(key)] = List<String>.from(value);
      });
    }
  }

  Future<void> _saveEvents() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    Map<String, dynamic> encodedEvents = {};
    _events.forEach((key, value) {
      encodedEvents[key.toIso8601String()] = value;
    });
    await prefs.setString('events', json.encode(encodedEvents));
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    setState(() {
      _selectedDay = selectedDay;
    });
  }
  void _signIn() {
    if (_events[_selectedDay] == null) {
      _events[_selectedDay] = [];
    }
    _events[_selectedDay]!.add('Signed In on ${_selectedDay.toLocal()}');
    _saveEvents();  // Save events after signing in

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Signed in on ${_selectedDay.toLocal()}')),
    );
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(
            title: Text('签到'),
          centerTitle: true,
          automaticallyImplyLeading: false,
          backgroundColor: Color.fromRGBO(181, 231, 253, 100),
        ),
        body:Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color.fromRGBO(181, 231, 253, 100), Colors.white],
            ),
          ),
          child:  Column(
            children: [
              SizedBox(height: 20),
              TableCalendar(
                firstDay: DateTime(DateTime.now().year, 1, 1), // 从当前年份的1月1日开始
                lastDay: DateTime(DateTime.now().year, 12, 31), // 到当前年份的12月31日结束
                focusedDay: _selectedDay,
                selectedDayPredicate: (day) => isSameDay(day, _selectedDay),
                onDaySelected: _onDaySelected,
              ),
              SizedBox(height: 30),
              InkWell(
                onTap: _signIn,
                child: Text('点击此处进行签到'),
              ),
              SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: _events[_selectedDay]?.length ?? 0,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(_events[_selectedDay]![index]),
                    );
                  },
                ),
              ),
            ],
          ),
        )
      );
  }
}
