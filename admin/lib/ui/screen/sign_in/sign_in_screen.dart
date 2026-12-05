import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../dependency_injection.dart';
import '../../config/router/app_router.dart';
import '../../service/dialog_service.dart';
import 'cubit/sign_in_cubit.dart';
import 'cubit/sign_in_state.dart';
import 'sign_in_body.dart';

@RoutePage()
class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt.get<SignInCubit>()..initialize(),
    child: const _Content(),
  );
}

class _Content extends StatelessWidget {
  const _Content();

  void _onStatusChanged(BuildContext context, SignInState state) {
    switch (state.status) {
      case SignInStateStatus.userIsAlreadySignedIn:
        context.replaceRoute(const HomeRoute());
      case SignInStateStatus.failure:
        getIt<DialogService>().showSnackbarMessage(
          'Nie udało się zalogować. Spróbuj ponownie.',
        );
      case SignInStateStatus.loading || SignInStateStatus.completed:
        break;
    }
  }

  @override
  Widget build(BuildContext context) => BlocListener<SignInCubit, SignInState>(
    listenWhen: (prevState, currState) => prevState.status != currState.status,
    listener: _onStatusChanged,
    child: Scaffold(
      appBar: AppBar(title: const Text('Zaloguj się')),
      body: const SignInBody(),
    ),
  );
}
