import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:prac9/features/reminders/presentation/cubit/reminders_cubit.dart';
import 'package:prac9/features/reminders/domain/models/reminder.dart';

class RemindersScreen extends StatelessWidget {
  const RemindersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RemindersCubit(),
      child: const _RemindersScreenContent(),
    );
  }
}

class _RemindersScreenContent extends StatefulWidget {
  const _RemindersScreenContent();

  @override
  State<_RemindersScreenContent> createState() => _RemindersScreenContentState();
}

class _RemindersScreenContentState extends State<_RemindersScreenContent> {
  void _addNewReminder(BuildContext context) {
    _showAddEditReminderDialog(context, null);
  }

  void _editReminder(BuildContext context, Reminder reminder) {
    _showAddEditReminderDialog(context, reminder);
  }

  void _showAddEditReminderDialog(BuildContext context, Reminder? reminder) {
    final isEditing = reminder != null;
    final titleController = TextEditingController(text: reminder?.title ?? '');
    TimeOfDay selectedTime = reminder?.time ?? TimeOfDay.now();
    List<int> selectedDays = List.from(reminder?.repeatDays ?? [1, 2, 3, 4, 5, 6, 7]);

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(isEditing ? 'Редактировать' : 'Новое напоминание'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: 'Название',
                        hintText: 'Например: Утренний стакан воды',
                      ),
                    ),
                    const SizedBox(height: 16),
                    ListTile(
                      leading: const Icon(Icons.access_time),
                      title: const Text('Время'),
                      subtitle: Text(selectedTime.format(context)),
                      onTap: () async {
                        final time = await showTimePicker(
                          context: context,
                          initialTime: selectedTime,
                        );
                        if (time != null) {
                          setState(() => selectedTime = time);
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    const Text('Повторять:'),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        _buildDayChip('Пн', 1, selectedDays, setState),
                        _buildDayChip('Вт', 2, selectedDays, setState),
                        _buildDayChip('Ср', 3, selectedDays, setState),
                        _buildDayChip('Чт', 4, selectedDays, setState),
                        _buildDayChip('Пт', 5, selectedDays, setState),
                        _buildDayChip('Сб', 6, selectedDays, setState),
                        _buildDayChip('Вс', 7, selectedDays, setState),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Отмена'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final cubit = context.read<RemindersCubit>();
                    final newReminder = Reminder(
                      id: reminder?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
                      title: titleController.text.isEmpty ? 'Напоминание' : titleController.text,
                      time: selectedTime,
                      isActive: true,
                      repeatDays: selectedDays,
                    );

                    if (isEditing) {
                      cubit.updateReminder(newReminder);
                    } else {
                      cubit.addReminder(newReminder);
                    }
                    Navigator.pop(context);
                  },
                  child: Text(isEditing ? 'Сохранить' : 'Добавить'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildDayChip(
      String label,
      int day,
      List<int> selectedDays,
      void Function(void Function()) setState,
      ) {
    final isSelected = selectedDays.contains(day);
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          if (selected) {
            if (!selectedDays.contains(day)) {
              selectedDays.add(day);
            }
          } else {
            selectedDays.remove(day);
          }
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RemindersCubit, RemindersState>(
      builder: (context, state) {
        final cubit = context.read<RemindersCubit>();

        return Scaffold(
          appBar: AppBar(
            title: const Text('Напоминания'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.pop(),
            ),
          ),
          body: state is RemindersLoaded
              ? _buildRemindersList(context, state.reminders, cubit)
              : const Center(child: CircularProgressIndicator()),
          floatingActionButton: FloatingActionButton(
            onPressed: () => _addNewReminder(context),
            child: const Icon(Icons.add),
            tooltip: 'Добавить напоминание',
          ),
        );
      },
    );
  }

  Widget _buildRemindersList(BuildContext context, List<Reminder> reminders, RemindersCubit cubit) {
    if (reminders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.notifications_none, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'Нет напоминаний',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Добавьте напоминание, чтобы не забывать\nпить воду в течение дня',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[500]),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: reminders.length,
      itemBuilder: (context, index) {
        final reminder = reminders[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: reminder.isActive ? Colors.blue[50] : Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.notifications,
                color: reminder.isActive ? Colors.blue : Colors.grey,
              ),
            ),
            title: Text(reminder.title),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(
                  '${reminder.getTimeFormatted(context)} • ${reminder.getRepeatDaysText()}',
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
            trailing: Switch(
              value: reminder.isActive,
              onChanged: (value) => cubit.toggleReminder(reminder.id),
            ),
            onTap: () => _editReminder(context, reminder),
            onLongPress: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Удалить напоминание?'),
                  content: Text('Вы уверены, что хотите удалить напоминание "${reminder.title}"?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Отмена'),
                    ),
                    TextButton(
                      onPressed: () {
                        cubit.deleteReminder(reminder.id);
                        Navigator.pop(context);
                      },
                      child: const Text(
                        'Удалить',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}