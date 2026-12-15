import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:win/core/component/floating_buttons/expandable_fab/expandable_fab_bloc.dart';

class ExpandableFabDemo extends StatelessWidget {
  const ExpandableFabDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ExpandableFabBloc(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Expandable FAB Demo')),
        body: const Center(child: Text('Tap the button to expand the menu')),
        floatingActionButton:
            BlocBuilder<ExpandableFabBloc, ExpandableFabState>(
              builder: (context, state) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (state.isOpen) ...[
                      FloatingActionButton.small(
                        key: const ValueKey('fab-menu-item-1'),
                        heroTag: 'fab-menu-1',
                        tooltip: 'Add',
                        onPressed: () {},
                        child: const Icon(Icons.add),
                      ),
                      const SizedBox(height: 12),
                      FloatingActionButton.small(
                        key: const ValueKey('fab-menu-item-2'),
                        heroTag: 'fab-menu-2',
                        tooltip: 'Edit',
                        onPressed: () {},
                        child: const Icon(Icons.edit),
                      ),
                      const SizedBox(height: 12),
                      FloatingActionButton.small(
                        key: const ValueKey('fab-menu-item-3'),
                        heroTag: 'fab-menu-3',
                        tooltip: 'Share',
                        onPressed: () {},
                        child: const Icon(Icons.share),
                      ),
                      const SizedBox(height: 12),
                    ],
                    FloatingActionButton(
                      key: const ValueKey('fab-toggle-button'),
                      heroTag: 'fab-main',
                      onPressed: () {
                        context.read<ExpandableFabBloc>().add(
                          const ExpandableFabToggled(),
                        );
                      },
                      child: Icon(state.isOpen ? Icons.close : Icons.menu),
                    ),
                  ],
                );
              },
            ),
      ),
    );
  }
}
