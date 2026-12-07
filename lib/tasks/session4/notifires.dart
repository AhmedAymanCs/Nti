abstract class Notifires {
  String messageContent;
  Notifires(this.messageContent);
  void send() {}
}

class EmailNotifires extends Notifires {
  EmailNotifires(super.messageContent);

  @override
  void send() {
    print('Message :$messageContent \n 1 unit cost');
  }
}

class SmsNotifires extends Notifires {
  SmsNotifires(super.messageContent);
  @override
  void send() {
    print('Message :$messageContent \n 3 unit cost');
  }
}

class PushNotifires extends Notifires {
  PushNotifires(super.messageContent);
  @override
  void send() {
    print('Message :$messageContent \n 0.5 unit cost');
  }
}

class NotifiresSystem {
  static void run() {
    EmailNotifires email = EmailNotifires('Hello Ahmed');
    SmsNotifires sms = SmsNotifires('Ok');
    email.send();
    sms.send();
  }
}
