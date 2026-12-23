import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vcare/core/features/doctor/logic/doctor_cubit.dart';
import 'package:vcare/core/features/doctor/logic/doctor_state.dart';

class SearchDoctorScreen extends StatelessWidget {
  const SearchDoctorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DoctorCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('البحث عن طبيب')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'ابحث باسم الطبيب',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                if (value.isNotEmpty) {
                  cubit.searchDoctor(value);
                }
              },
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
                      return const Center(child: Text('لا توجد نتائج'));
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
                  return const Center(child: Text('اكتب اسم الطبيب للبحث'));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}