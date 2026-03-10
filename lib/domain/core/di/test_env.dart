import 'package:flutter_application_1/domain/core/di/env.dart';

class TestEnv extends Env {
  TestEnv(String env)
      : super(
          env: env,
          domainUrl: 'https://jsonplaceholder.typicode.com',
        );
}
