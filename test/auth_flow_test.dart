import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vcare/core/features/auth/data/auth_repo.dart';
import 'package:vcare/core/features/auth/logic/auth_cubit.dart';
import 'package:vcare/core/features/auth/presentation/screens/login_screen.dart';
import 'package:vcare/core/routing/app_router.dart';
import 'package:vcare/core/utils/cache_helper.dart';

import 'helpers/fake_api_consumer.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await CacheHelper.init();
  });

  Widget buildLoginScreen(AuthCubit cubit) {
    return MaterialApp(
      routes: <String, WidgetBuilder>{
        Routes.home: (_) => const Scaffold(body: Text('HOME_PLACEHOLDER')),
      },
      home: BlocProvider<AuthCubit>.value(value: cubit, child: const LoginScreen()),
    );
  }

  testWidgets('a successful login stores the token and opens the home screen', (tester) async {
    final api = FakeApiConsumer(<dynamic>[
      <String, dynamic>{
        'status': true,
        'message': 'login ok',
        'data': <String, dynamic>{'token': 'fake-token'},
      },
    ]);
    final cubit = AuthCubit(AuthRepo(api));

    await tester.pumpWidget(buildLoginScreen(cubit));
    await tester.enterText(find.byType(TextField).at(0), 'ahmed@example.com');
    await tester.enterText(find.byType(TextField).at(1), 'secret123');
    await tester.tap(find.text('دخول'));
    await tester.pumpAndSettle();

    expect(api.requests, hasLength(1));
    expect(api.requests.single['method'], 'POST');
    expect(api.requests.single['path'], 'auth/login');
    expect((api.requests.single['data'] as Map)['email'], 'ahmed@example.com');
    expect(CacheHelper.getData(key: 'token'), 'fake-token');
    expect(find.text('HOME_PLACEHOLDER'), findsOneWidget);
  });

  testWidgets('a rejected login shows the API message and stays on the screen', (tester) async {
    final api = FakeApiConsumer(<dynamic>[
      <String, dynamic>{'status': false, 'message': 'بيانات الدخول غير صحيحة'},
    ]);
    final cubit = AuthCubit(AuthRepo(api));

    await tester.pumpWidget(buildLoginScreen(cubit));
    await tester.enterText(find.byType(TextField).at(0), 'ahmed@example.com');
    await tester.enterText(find.byType(TextField).at(1), 'wrong');
    await tester.tap(find.text('دخول'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('بيانات الدخول غير صحيحة'), findsOneWidget);
    expect(find.text('HOME_PLACEHOLDER'), findsNothing);
    expect(CacheHelper.getData(key: 'token'), isNull);
  });
}
