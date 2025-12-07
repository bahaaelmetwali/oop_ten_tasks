// ignore_for_file: avoid_print

abstract class Listener {
  void listen(String news);
}

class Bahaa implements Listener {
  @override
  void listen(String news) {
    print('Hey, Bahaa $news');
  }
}

class Bashar implements Listener {
  @override
  void listen(String news) {
    print('Hey, Bashar $news');
  }
}

abstract class Event {
  void subscribe(Listener listener);
  void unsubscribe(Listener listener);
  void emitting(String updatedNews);
}

class EventBus extends Event {
  List<Listener> listeners = [];
  String oldNews = 'Iphone 18 is not released yet';

  @override
  void subscribe(Listener listener) {
    listeners.add(listener);
  }

  @override
  void unsubscribe(Listener listener) {
    listeners.remove(listener);
  }

  @override
  void emitting(String updatedNews) {
    oldNews = updatedNews;
    for (var listener in listeners) {
      listener.listen(oldNews);
    }
  }
}

void main() {
  EventBus eventBus = EventBus();
  Bahaa bahaa = Bahaa();
  Bashar bashar = Bashar();

  eventBus.subscribe(bahaa);
  eventBus.subscribe(bashar);
  eventBus.emitting('Iphone 18 is released yet');
  eventBus.unsubscribe(bashar);
  eventBus.emitting('hello world');
}
