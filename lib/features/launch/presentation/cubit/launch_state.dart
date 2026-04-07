import 'package:equatable/equatable.dart';

sealed class LaunchState extends Equatable {
  const LaunchState();

  @override
  List<Object?> get props => [];
}

final class LaunchInitial extends LaunchState {
  const LaunchInitial();
}

final class LaunchLoading extends LaunchState {
  const LaunchLoading();
}

final class LaunchSuccess extends LaunchState {
  final String result;

  const LaunchSuccess({required this.result});

  @override
  List<Object?> get props => [result];
}

final class LaunchFailure extends LaunchState {
  const LaunchFailure();
}
