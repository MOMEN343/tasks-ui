import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/features/joud/data/joud_home_mock_repository.dart';
import 'package:tasks_ui/features/joud/presentation/controllers/joud_home_controller.dart';
import 'package:tasks_ui/features/joud/presentation/models/joud_home_view_data.dart';

final joudHomeRepositoryProvider = Provider<JoudHomeMockRepository>(
  (ref) => const JoudHomeMockRepository(),
);

final joudHomeControllerProvider =
    NotifierProvider<JoudHomeController, JoudHomeViewData>(
      JoudHomeController.new,
    );
