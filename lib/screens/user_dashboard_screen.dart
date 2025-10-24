import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'package:queue_management/providers/queue_provider.dart';
import 'package:queue_management/widgets/glassmorphic_card.dart';

class UserDashboardScreen extends StatelessWidget {
  final String queueId;
  final String userId;

  const UserDashboardScreen({super.key, required this.queueId, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Turn'),
      ),
      body: Consumer<QueueProvider>(
        builder: (context, queueProvider, child) {
          final queue = queueProvider.getQueueById(queueId);
          if (queue == null) {
            return const Center(child: Text('Queue not found!'));
          }

          final user = queue.users.firstWhere((user) => user.id == userId);

          final isMyTurn = user.queueNumber == queue.currentNumber;
          final peopleAhead = user.queueNumber - queue.currentNumber - 1;

          return Center(
            child: GlassmorphicCard(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      queue.name,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Hello, ${user.name}!',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Your number is',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${user.queueNumber}',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 30),
                    Text(
                      'Currently serving',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${queue.currentNumber}',
                      style: Theme.of(context).textTheme.displayMedium?.copyWith(color: Theme.of(context).primaryColor),
                    ),
                    const SizedBox(height: 30),
                    if (isMyTurn)
                      Text(
                        'It\'s your turn!',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Theme.of(context).colorScheme.secondary),
                      ).animate(onPlay: (controller) => controller.repeat()).shimmer(duration: 1200.ms, color: Theme.of(context).colorScheme.secondary)
                    else
                      Text(
                        'There are $peopleAhead people ahead of you.',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                  ],
                ),
              ),
            ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.5, end: 0),
          );
        },
      ),
    );
  }
}
