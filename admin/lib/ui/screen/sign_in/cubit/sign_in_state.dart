import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_in_state.freezed.dart';

enum SignInStateStatus { loading, failure, completed, userIsAlreadySignedIn }

@freezed
abstract class SignInState with _$SignInState {
  const SignInState._();

  const factory SignInState({
    @Default(SignInStateStatus.loading) SignInStateStatus status,
  }) = _SignInState;

  bool get isUserAlreadySignedIn =>
      status == SignInStateStatus.userIsAlreadySignedIn;
}
