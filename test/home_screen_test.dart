import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vcare/core/features/home/data/home_repo.dart';
import 'package:vcare/core/features/home/logic/home_cubit.dart';
import 'package:vcare/core/features/home/presentation/home_screen.dart';
import 'package:vcare/core/utils/cache_helper.dart';

import 'helpers/fake_api_consumer.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{'token': 'fake-token'});
    await CacheHelper.init();
  });

  testWidgets('the home screen lists the doctors returned by the API', (tester) async {
    final api = FakeApiConsumer(<dynamic>[
      <String, dynamic>{
        'status': true,
        'data': <dynamic>[
          <String, dynamic>{'id': 1, 'name': 'Dr. Mona Adel', 'email': 'mona@vcare.test'},
          <String, dynamic>{'id': 2, 'name': 'Dr. Karim Fathy', 'email': 'karim@vcare.test'},
        ],
      },
    ]);
    final cubit = HomeCubit(HomeRepo(api));

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<HomeCubit>.value(value: cubit, child: const HomeScreen()),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('Dr. Mona Adel'), findsOneWidget);
    expect(find.text('Dr. Karim Fathy'), findsOneWidget);
    expect(api.requests.single['path'], 'home/index');
    expect((api.requests.single['headers'] as Map)['Authorization'], 'Bearer fake-token');
  });

  testWidgets('the home screen shows the API error message when the call fails', (tester) async {
    final api = FakeApiConsumer(<dynamic>[
      <String, dynamic>{'status': false, 'message': 'انتهت الجلسة'},
    ]);
    final cubit = HomeCubit(HomeRepo(api));

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<HomeCubit>.value(value: cubit, child: const HomeScreen()),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('انتهت الجلسة'), findsOneWidget);
  });
}
