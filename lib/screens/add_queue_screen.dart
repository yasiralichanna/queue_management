import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import 'package:queue_management/models/queue.dart';
import 'package:queue_management/providers/queue_provider.dart';
import 'package:queue_management/widgets/glassmorphic_card.dart';

class AddQueueScreen extends StatefulWidget {
  const AddQueueScreen({super.key});

  @override
  State<AddQueueScreen> createState() => _AddQueueScreenState();
}

class _AddQueueScreenState extends State<AddQueueScreen> {
  final _formKey = GlobalKey<FormState>();
  String _queueName = '';
  String _queueDescription = '';

  void _trySubmit() {
    final isValid = _formKey.currentState!.validate();
    FocusScope.of(context).unfocus();

    if (isValid) {
      _formKey.currentState!.save();
      final newQueue = Queue(
        id: const Uuid().v4(),
        name: _queueName,
        description: _queueDescription,
        users: [],
      );
      Provider.of<QueueProvider>(context, listen: false).addQueue(newQueue);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Queue'),
      ),
      body: Center(
        child: GlassmorphicCard(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    TextFormField(
                      key: const ValueKey('name'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a queue name.';
                        }
                        return null;
                      },
                      decoration: const InputDecoration(labelText: 'Queue Name'),
                      onSaved: (value) {
                        _queueName = value!;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      key: const ValueKey('description'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a description.';
                        }
                        return null;
                      },
                      decoration: const InputDecoration(labelText: 'Description'),
                      onSaved: (value) {
                        _queueDescription = value!;
                      },
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: _trySubmit,
                      child: const Text('Add Queue'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.5, end: 0),
      ),
    );
  }
}
