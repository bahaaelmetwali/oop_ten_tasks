// ignore_for_file: avoid_print

import 'dart:io';

abstract class NotificationChannel {
  void send(message);
}

class EmailNotification implements NotificationChannel {
  @override
  void send(message) {
    print('EmailNotification is : $message ');
  }
}

class SMSNotification implements NotificationChannel {
  @override
  void send(message) {
    print('SMSNotification is : $message ');
  }
}

class PushNotification implements NotificationChannel {
  @override
  void send(message) {
    print('PushNotification is : $message ');
  }
}

void main() {
  final String message = 'Welcome';

  print(
    'choose source of notification : 1-EmailNotification 2-SMSNotification 3-PushNotification',
  );
  String? choice = stdin.readLineSync();
  NotificationChannel notificationChannel;
  switch (choice) {
    case '1':
      notificationChannel = EmailNotification();
      break;
    case '2':
      notificationChannel = SMSNotification();
    case '3':
      notificationChannel = PushNotification();
      break;
    default:
      throw Exception('Pleas choice A Valid Number from 1 to 3');
  }
  notificationChannel.send(message);
}
