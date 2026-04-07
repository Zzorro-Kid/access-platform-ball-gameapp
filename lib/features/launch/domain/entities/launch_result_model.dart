import 'package:equatable/equatable.dart';

class LaunchResultModel extends Equatable {
  final String result;

  const LaunchResultModel({required this.result});

  @override
  List<Object?> get props => [result];
}
