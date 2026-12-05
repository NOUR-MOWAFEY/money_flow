import 'package:flutter/foundation.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';

@immutable
abstract class EnvironmentsState {}

class EnvironmentsInitial extends EnvironmentsState {}

class EnvironmentsLoading extends EnvironmentsState {}

class EnvironmentsSuccess extends EnvironmentsState {
  final List<EnvironmentModel> environments;
  final double totalIsolatedBalance;
  final int activeCount;
  final int closedCount;

  factory EnvironmentsSuccess(List<EnvironmentModel> environments) {
    var isolated = 0.0;
    var active = 0;
    var closed = 0;
    for (final env in environments) {
      if (env.isClosed) {
        closed++;
      } else {
        active++;
        isolated += env.currentBalance;
      }
    }
    return EnvironmentsSuccess._(
      environments: environments,
      totalIsolatedBalance: isolated,
      activeCount: active,
      closedCount: closed,
    );
  }

  EnvironmentsSuccess._({
    required this.environments,
    required this.totalIsolatedBalance,
    required this.activeCount,
    required this.closedCount,
  });
}

class EnvironmentsFailure extends EnvironmentsState {
  final String message;
  EnvironmentsFailure(this.message);
}
