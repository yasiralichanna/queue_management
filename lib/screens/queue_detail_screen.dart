import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import 'package:queue_management/models/user.dart';
import 'package:queue_management/providers/queue_provider.dart';
import 'package:queue_management/widgets/glassmorphic_card.dart';
import 'package:queue_management/screens/user_dashboard_screen.dart';

class QueueDetailScreen extends StatefulWidget {
  final String queueId;

  const QueueDetailScreen({super.key, required this.queueId});

  @override
  State<QueueDetailScreen> createState() => _QueueDetailScreenState();
}

class _QueueDetailScreenState extends State<QueueDetailScreen> {
  final _userNameController = TextEditingController();
  final _userEmailController = TextEditingController();

  void _addUser() {
    if (_userNameController.text.isEmpty || _userEmailController.text.isEmpty) {
      return;
    }
    final queueProvider = Provider.of<QueueProvider>(context, listen: false);
    final queue = queueProvider.getQueueById(widget.queueId);

    if (queue != null) {
      final newUser = User(
        id: const Uuid().v4(),
        name: _userNameController.text,
        email: _userEmailController.text,
        queueNumber: queue.lastNumber + 1,
      );
      queueProvider.addUserToQueue(widget.queueId, newUser);
      _userNameController.clear();
      _userEmailController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Consumer<QueueProvider>(
          builder: (context, queueProvider, child) {
            final queue = queueProvider.getQueueById(widget.queueId);
            return Text(queue?.name ?? 'Queue Details', style: GoogleFonts.orbitron());
          },
        ),
      ),
      body: Consumer<QueueProvider>(
        builder: (context, queueProvider, child) {
          final queue = queueProvider.getQueueById(widget.queueId);
          if (queue == null) {
            return const Center(child: Text('Queue not found!'));
          }
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GlassmorphicCard(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Description: ${queue.description}',
                            style: const TextStyle(fontSize: 18),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Current Number: ${queue.currentNumber}',
                            style: const TextStyle(fontSize: 18),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Next Number: ${queue.currentNumber + 1}',
                            style: const TextStyle(fontSize: 18),
                          ),
                        ],
                      ),
                    ),
                  ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.5, end: 0),
                  const SizedBox(height: 20),
                  GlassmorphicCard(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          TextField(
                            controller: _userNameController,
                            decoration: const InputDecoration(
                              labelText: 'Enter your name to join',
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _userEmailController,
                            decoration: const InputDecoration(
                              labelText: 'Enter your email to get notified',
                            ),
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: _addUser,
                            child: const Text('Join Queue'),
                          ),
                        ],
                      ),
                    ),
                  ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.5, end: 0),
                  const SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      onPressed: () => queueProvider.callNextUser(widget.queueId),
                      child: const Text('Call Next User'),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Users in Queue:',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Animate(
                    effects: const [FadeEffect(), SlideEffect()],
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: queue.users.length,
                      itemBuilder: (context, index) {
                        final user = queue.users[index];
                        return GlassmorphicCard(
                          child: ListTile(
                            title: Text(user.name, style: GoogleFonts.exo(fontWeight: FontWeight.bold)),
                            subtitle: Text('Queue Number: ${user.queueNumber}'),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.redAccent),
                              onPressed: () => queueProvider.removeUserFromQueue(widget.queueId, user.id),
                            ),
                          ),
                        ).animate().fadeIn(delay: (100 * index).ms).slideY(begin: 0.5, end: 0);
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}