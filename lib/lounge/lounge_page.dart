import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../generated/l10n.dart';
import '../constants/app_routes.dart';
import 'lounge_cubit.dart';

class LoungePage extends StatelessWidget {
  const LoungePage({super.key, required this.gameId, required this.isHost});

  final String gameId;
  final bool isHost;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoungeCubit(
        repo: context.read(),
        appState: context.read(),
      )..start(gameId: gameId, isHost: isHost),
      child: BlocListener<LoungeCubit, LoungeState>(
        listener: (context, state) {
          // Navigate to home when game is closed or doesn't exist
          state.maybeWhen(
            closed: () {
              debugPrint('Game closed, navigating to home');
              context.go(AppRoutes.home);
            },
            started: () {
              debugPrint('Game started, navigating to game');
              context.go('${AppRoutes.game}?gameId=$gameId');
            },
            orElse: () {},
          );
        },
        child: BlocBuilder<LoungeCubit, LoungeState>(
          builder: (context, state) {
            final s = S.of(context);
            return Scaffold(
              appBar: AppBar(title: Text(s.appTitle)),
              body: SafeArea(
                top: false,
                child: state.maybeWhen(
                  viewModel: (vm) => _Lounge(vm: vm),
                  started: () => const Center(child: CircularProgressIndicator()),
                  closed: () => const Center(child: CircularProgressIndicator()), // This will be brief before navigation
                  orElse: () => const Center(child: CircularProgressIndicator()),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Lounge extends StatelessWidget {
  const _Lounge({required this.vm});
  final LoungeViewModel vm;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(s.roomCode(vm.code), style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          Text(s.waitingForPlayers),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              itemCount: vm.players.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) => ListTile(
                leading: const Icon(Icons.person),
                title: Text(vm.players[index]),
              ),
            ),
          ),
          if (vm.isHost) ...[
            ElevatedButton(
              onPressed: vm.canStart
                  ? () => context.read<LoungeCubit>().startGame(vm.gameId)
                  : null,
              child: Text(S.of(context).startGame),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => context.read<LoungeCubit>().destroyGame(),
              child: Text(S.of(context).destroyGame),
            ),
          ] else ...[
            OutlinedButton(
              onPressed: () => context.read<LoungeCubit>().leaveGame(),
              child: Text(S.of(context).leaveGame),
            ),
          ],
        ],
      ),
    );
  }
}

