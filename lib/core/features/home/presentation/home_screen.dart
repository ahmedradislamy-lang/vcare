import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vcare/core/features/home/logic/home_cubit.dart';
import 'package:vcare/core/features/home/logic/home_state.dart';
import 'package:vcare/core/routing/app_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().getHomeData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الرئيسية'),
        actions: [
          IconButton(
            tooltip: 'البحث عن طبيب',
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.pushNamed(context, Routes.doctorSearch),
          ),
          IconButton(
            tooltip: 'فلترة الأطباء',
            icon: const Icon(Icons.filter_list),
            onPressed: () => Navigator.pushNamed(context, Routes.doctorFilter),
          ),
          IconButton(
            tooltip: 'الملف الشخصي',
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, Routes.profile),
          ),
        ],
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is HomeErrorState) {
            return Center(child: Text(state.error));
          } else if (state is HomeSuccessState) {
            if (state.doctors.isEmpty) {
              return const Center(child: Text('لا يوجد أطباء متاحون حالياً'));
            }
            return ListView.builder(
              itemCount: state.doctors.length,
              itemBuilder: (context, index) {
                final doctor = state.doctors[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.person)),
                    title: Text(doctor['name'] ?? 'دكتور'),
                    subtitle: Text(doctor['email'] ?? ''),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.pushNamed(
                      context,
                      Routes.booking,
                      arguments: doctor['id']?.toString(),
                    ),
                  ),
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
