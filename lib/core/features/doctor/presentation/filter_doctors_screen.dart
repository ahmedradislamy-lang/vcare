import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vcare/core/features/doctor/logic/doctor_cubit.dart';
import 'package:vcare/core/features/doctor/logic/doctor_state.dart';

class FilterDoctorsScreen extends StatefulWidget {
  const FilterDoctorsScreen({super.key});

  @override
  State<FilterDoctorsScreen> createState() => _FilterDoctorsScreenState();
}

class _FilterDoctorsScreenState extends State<FilterDoctorsScreen> {
  String? selectedCityId;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DoctorCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('فلترة الأطباء')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              hint: const Text('اختر المدينة'),
              items: const [
                DropdownMenuItem(value: "7", child: Text('القاهرة / الجيزة')),
                DropdownMenuItem(value: "1", child: Text('الإسكندرية')),
              ],
              onChanged: (val) {
                setState(() {
                  selectedCityId = val;
                });
                if (val != null) {
                  cubit.filterDoctors(val);
                }
              },
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<DoctorCubit, DoctorState>(
                builder: (context, state) {
                  if (state is DoctorLoadingState) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is DoctorErrorState) {
                    return Center(child: Text(state.error));
                  } else if (state is DoctorSuccessState) {
                    if (state.doctors.isEmpty) {
                      return const Center(child: Text('لا يوجد أطباء في هذه المدينة'));
                    }
                    return ListView.builder(
                      itemCount: state.doctors.length,
                      itemBuilder: (context, index) {
                        final doc = state.doctors[index];
                        return Card(
                          child: ListTile(
                            leading: const CircleAvatar(child: Icon(Icons.person)),
                            title: Text(doc['name'] ?? ''),
                            subtitle: Text(doc['email'] ?? ''),
                          ),
                        );
                      },
                    );
                  }
                  return const Center(child: Text('اختر مدينة لتصفية الأطباء'));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}