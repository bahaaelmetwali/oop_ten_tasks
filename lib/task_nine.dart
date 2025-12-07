// ignore_for_file: avoid_print

abstract class Plugin {
  final String name;
  Plugin(this.name);
  void execute(String name);
}

class LoggerPlugin extends Plugin {
  LoggerPlugin(super.name);
  @override
  void execute(String name) {
    print('$name:LoggerPlugin Printed');
  }
}

class AnalyticsPlugin extends Plugin {
  AnalyticsPlugin(super.name);
  @override
  void execute(String name) {
    print('$name:AnalyticsPlugin Printed');
  }
}

class Application {
  List<Plugin> plugins = [];
  void register(Plugin plugin) {
    plugins.add(plugin);
  }

  void remove(Plugin plugin) {
    plugins.remove(plugin);
  }

  run() {
    for (var plugin in plugins) {
      plugin.execute(plugin.name);
    }
  }
}

void main() {
  Application application = Application();
  Plugin firstPlugin = LoggerPlugin('firstPlugin');
  application.register(firstPlugin);
  Plugin secondPlugin = LoggerPlugin('secondPlugin');
  application.register(secondPlugin);
  application.run();
}
