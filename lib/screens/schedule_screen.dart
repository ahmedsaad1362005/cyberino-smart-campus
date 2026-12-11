import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:hive_flutter/hive_flutter.dart';

typedef ClassItem = Map<String, String>;

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  final List<String> _days = ['All', 'Sat', 'Sun', 'Mon', 'Tue', 'Wed', 'Thu'];
  String _selectedDay = 'All';
  bool _isWriting = false;

  final _scheduleBox = Hive.box<List>('schedules');
  late final String? _userId;
  List<ClassItem> _classes = [];

  @override
  void initState() {
    super.initState();

    _userId = FirebaseAuth.instance.currentUser?.uid;
    final userId = _userId;
    if (userId == null) return;

    final savedClasses = _scheduleBox.get(userId);
    if (savedClasses == null) return;

    _classes = savedClasses
        .map((item) => Map<String, String>.from(item as Map))
        .toList();
  }

  Future<void> _saveClasses(List<ClassItem> updatedClasses) async {
    final userId = _userId;
    if (userId == null) {
      throw StateError('No signed-in user.');
    }

    setState(() => _isWriting = true);
    try {
      await _scheduleBox.put(userId, updatedClasses);
      if (mounted) setState(() => _classes = updatedClasses);
    } finally {
      if (mounted) setState(() => _isWriting = false);
    }
  }

  void _showClassFormDialog({ClassItem? existingClass, int? index}) {
    final courseController = TextEditingController(
      text: existingClass?['course'] ?? '',
    );
    final timeController = TextEditingController(
      text: existingClass?['time'] ?? '',
    );
    final roomController = TextEditingController(
      text: existingClass?['room'] ?? '',
    );
    String selectedDay = existingClass?['day'] ?? 'Sat';
    final formKey = GlobalKey<FormState>();
    bool isSaving = false;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(
                existingClass == null ? 'Add Class' : 'Edit Class',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              content: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: courseController,
                        decoration: const InputDecoration(
                          labelText: 'Course Name',
                          prefixIcon: Icon(Icons.book_outlined),
                        ),
                        validator: (val) => val == null || val.trim().isEmpty
                            ? 'Enter course name'
                            : null,
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        initialValue: selectedDay,
                        decoration: const InputDecoration(
                          labelText: 'Day',
                          prefixIcon: Icon(Icons.calendar_today_outlined),
                        ),
                        items: _days
                            .where((d) => d != 'All')
                            .map(
                              (day) => DropdownMenuItem(
                                value: day,
                                child: Text(day),
                              ),
                            )
                            .toList(),
                        onChanged: (val) {
                          if (val != null) {
                            setDialogState(() => selectedDay = val);
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: timeController,
                        decoration: const InputDecoration(
                          labelText: 'Time (e.g. 10:00 AM)',
                          prefixIcon: Icon(Icons.access_time_rounded),
                        ),
                        validator: (val) => val == null || val.trim().isEmpty
                            ? 'Enter class time'
                            : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: roomController,
                        decoration: const InputDecoration(
                          labelText: 'Room / Lab',
                          prefixIcon: Icon(Icons.meeting_room_outlined),
                        ),
                        validator: (val) => val == null || val.trim().isEmpty
                            ? 'Enter room name'
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: isSaving
                      ? null
                      : () async {
                          if (!formKey.currentState!.validate()) return;

                          final entry = <String, String>{
                            'course': courseController.text.trim(),
                            'day': selectedDay,
                            'time': timeController.text.trim(),
                            'room': roomController.text.trim(),
                          };

                          final updatedClasses = List<ClassItem>.of(_classes);

                          if (index == null) {
                            updatedClasses.add(entry);
                          } else {
                            updatedClasses[index] = entry;
                          }

                          setDialogState(() => isSaving = true);

                          try {
                            await _saveClasses(updatedClasses);
                            if (context.mounted &&
                                ModalRoute.of(context)?.isCurrent == true) {
                              Navigator.pop(context);
                            }
                          } catch (_) {
                            if (!context.mounted) return;

                            setDialogState(() => isSaving = false);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Could not save the class.'),
                              ),
                            );
                          }
                        },
                  child: Text(existingClass == null ? 'Add' : 'Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _deleteClass(int index) async {
    final updatedClasses = List<ClassItem>.of(_classes)..removeAt(index);
    try {
      await _saveClasses(updatedClasses);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Class removed from schedule')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not delete the class.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredClasses = _selectedDay == 'All'
        ? _classes
        : _classes.where((c) => c['day'] == _selectedDay).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('My Schedule')),
      body: Column(
        children: [
          SizedBox(
            height: 60,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              scrollDirection: Axis.horizontal,
              itemCount: _days.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final day = _days[index];
                final isSelected = _selectedDay == day;
                return ChoiceChip(
                  label: Text(day),
                  selected: isSelected,
                  selectedColor: AppTheme.royalBlue,
                  labelStyle: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
                  onSelected: (_) => setState(() => _selectedDay = day),
                );
              },
            ),
          ),
          Expanded(
            child: filteredClasses.isEmpty
                ? const Center(child: Text('No classes scheduled for this day'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredClasses.length,
                    itemBuilder: (context, index) {
                      final item = filteredClasses[index];
                      final originalIndex = _classes.indexOf(item);
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: const BorderSide(color: Color(0x4D6D8BC0)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: AppTheme.royalBlue,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  item['day'] ?? '',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item['course'] ?? '',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge,
                                    ),
                                    const SizedBox(height: 6),
                                    Wrap(
                                      spacing: 12,
                                      runSpacing: 4,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(
                                              Icons.access_time_rounded,
                                              size: 16,
                                              color: AppTheme.tealAccent,
                                            ),
                                            const SizedBox(width: 4),
                                            Flexible(
                                              child: Text(item['time'] ?? ''),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(
                                              Icons.location_on_outlined,
                                              size: 16,
                                              color: AppTheme.slateBlue,
                                            ),
                                            const SizedBox(width: 4),
                                            Flexible(
                                              child: Text(item['room'] ?? ''),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.edit_outlined),
                                color: AppTheme.slateBlue,
                                onPressed: _isWriting
                                    ? null
                                    : () => _showClassFormDialog(
                                        existingClass: item,
                                        index: originalIndex,
                                      ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline_rounded),
                                color: Colors.redAccent,
                                onPressed: _isWriting
                                    ? null
                                    : () => _deleteClass(originalIndex),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppTheme.tealAccent,
        foregroundColor: AppTheme.darkBg,
        onPressed: _isWriting ? null : () => _showClassFormDialog(),
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}
