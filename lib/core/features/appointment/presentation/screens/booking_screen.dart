import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vcare/core/features/appointment/logic/appointment_cubit.dart';
import 'package:vcare/core/features/appointment/logic/appointment_state.dart';

class BookingScreen extends StatefulWidget {
  /// When the screen is opened from a doctor card, the doctor id is passed in
  /// so the field arrives pre-filled.
  final String? initialDoctorId;

  const BookingScreen({super.key, this.initialDoctorId});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<AppointmentCubit>();
    if (widget.initialDoctorId != null) {
      cubit.doctorIdController.text = widget.initialDoctorId!;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AppointmentCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('حجز موعد')),
      body: BlocConsumer<AppointmentCubit, AppointmentState>(
        listener: (context, state) {
          if (state is AppointmentSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.green),
            );
            Navigator.pop(context);
          } else if (state is AppointmentErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: cubit.doctorIdController,
                  decoration: const InputDecoration(
                    labelText: 'معرف الطبيب (Doctor ID)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: cubit.startTimeController,
                  decoration: const InputDecoration(
                    labelText: 'تاريخ ووقت الموعد (مثال: 2026-08-10 10:00:00)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: cubit.notesController,
                  decoration: const InputDecoration(
                    labelText: 'ملاحظات (اختياري)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 24),
                state is AppointmentLoadingState
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                        ),
                        onPressed: () => cubit.bookAppointment(),
                        child: const Text('تأكيد الحجز'),
                      ),
              ],
            ),
          );
        },
      ),
    );
  }
}
