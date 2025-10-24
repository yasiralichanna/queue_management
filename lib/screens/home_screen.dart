import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'package:queue_management/providers/queue_provider.dart';
import 'package:queue_management/screens/add_queue_screen.dart';
import 'package:queue_management/screens/queue_detail_screen.dart';
import 'package:queue_management/widgets/glassmorphic_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Queue Management',
          style: GoogleFonts.orbitron(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const AddQueueScreen()),
              );
            },
          ),
        ],
      ),
      body: Consumer<QueueProvider>(
        builder: (context, queueProvider, child) {
          if (queueProvider.queues.isEmpty) {
            return const Center(
              child: Text('No queues available. Add a new queue!'),
            ).animate().fadeIn(duration: 300.ms);
          }
          return Animate(
            effects: const [FadeEffect(), SlideEffect()],
            child: ListView.builder(
              itemCount: queueProvider.queues.length,
              itemBuilder: (context, index) {
                final queue = queueProvider.queues[index];
                return GlassmorphicCard(
                  child: ListTile(
                    title: Text(queue.name, style: GoogleFonts.exo(fontWeight: FontWeight.bold)),
                    subtitle: Text(queue.description),
                    trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Current: ${queue.currentNumber} / Last: ${queue.lastNumber}'),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () => queueProvider.removeQueue(queue.id),
                      ),
                    ],
                  ),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => QueueDetailScreen(queueId: queue.id),
                        ),
                      );
                    },
                  ),
                ).animate().fadeIn(delay: (100 * index).ms).slideY(begin: 0.5, end: 0);
              },
            ),
          );
        },
      ),
    );

  }}