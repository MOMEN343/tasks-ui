import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/features/joud/data/joud_home_mock_repository.dart';

final joudHomeRepositoryProvider = Provider<JoudHomeMockRepository>(
  (ref) => const JoudHomeMockRepository(),
);
