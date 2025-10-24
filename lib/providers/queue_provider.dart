import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:queue_management/models/queue.dart';
import 'package:queue_management/models/user.dart';

class QueueProvider with ChangeNotifier {
  late Box<Queue> _queueBox;

  QueueProvider() {
    _queueBox = Hive.box<Queue>('queues');
  }

  List<Queue> get queues => _queueBox.values.toList();

  void addQueue(Queue queue) {
    _queueBox.put(queue.id, queue);
    notifyListeners();
  }

  void removeQueue(String queueId) {
    _queueBox.delete(queueId);
    notifyListeners();
  }

  void addUserToQueue(String queueId, User user) {
    final queue = _queueBox.get(queueId);
    if (queue != null) {
      queue.users.add(user);
      queue.lastNumber++;
      queue.save();
      notifyListeners();
    }
  }

  void removeUserFromQueue(String queueId, String userId) {
    final queue = _queueBox.get(queueId);
    if (queue != null) {
      final userIndex = queue.users.indexWhere((user) => user.id == userId);
      if (userIndex != -1) {
        final removedUser = queue.users[userIndex];
        if (removedUser.queueNumber < queue.currentNumber) {
          queue.currentNumber--;
        }

        queue.users.removeAt(userIndex);
        queue.lastNumber--;

        for (var i = userIndex; i < queue.users.length; i++) {
          queue.users[i].queueNumber--;
        }

        queue.save();
        notifyListeners();
      }
    }
  }

  void callNextUser(String queueId) {
    final queue = _queueBox.get(queueId);
    if (queue != null && queue.users.isNotEmpty) {
      final nextUserIndex = queue.users.indexWhere((user) => user.queueNumber > queue.currentNumber);
      if (nextUserIndex != -1) {
        final nextUser = queue.users[nextUserIndex];
        queue.currentNumber = nextUser.queueNumber;
        queue.users.removeAt(nextUserIndex);
        queue.save();
        notifyListeners();
      }
    }
  }

  Queue? getQueueById(String queueId) {
    return _queueBox.get(queueId);
  }
}