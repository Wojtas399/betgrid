import 'package:betgrid/data/repository/auth/auth_repository.dart';
import 'package:betgrid/ui/screen/sign_in/cubit/sign_in_cubit.dart';
import 'package:betgrid/ui/screen/sign_in/cubit/sign_in_state.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  final authRepository = _MockAuthRepository();

  tearDown(() => reset(authRepository));

  group('signInWithGoogle', () {
    blocTest<SignInCubit, SignInState>(
      'emits failure when sign-in throws',
      setUp: () =>
          when(authRepository.signInWithGoogle)
              .thenThrow(Exception('no Google account')),
      build: () => SignInCubit(authRepository),
      act: (cubit) => cubit.signInWithGoogle(),
      expect: () => [isA<SignInStateLoading>(), isA<SignInStateFailure>()],
    );

    blocTest<SignInCubit, SignInState>(
      'emits failure again on a retry that also throws',
      setUp: () =>
          when(authRepository.signInWithGoogle)
              .thenThrow(Exception('no Google account')),
      build: () => SignInCubit(authRepository),
      act: (cubit) async {
        await cubit.signInWithGoogle();
        await cubit.signInWithGoogle();
      },
      expect: () => [
        isA<SignInStateLoading>(),
        isA<SignInStateFailure>(),
        isA<SignInStateLoading>(),
        isA<SignInStateFailure>(),
      ],
    );
  });
}
