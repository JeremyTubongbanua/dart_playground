import 'package:at_client/at_client.dart';

abstract class Hello {
  Future<void> sayHello(String name);
}

class HelloImpl extends Hello {
  @override
  Future<void> sayHello(String name) async {
    print('-------');
    print('Hello, $name!');
    print('-------');
  }
}
