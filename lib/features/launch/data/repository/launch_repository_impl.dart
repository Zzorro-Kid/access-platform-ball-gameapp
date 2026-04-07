import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import '../../../../core/constants/api_constants.dart';
import '../../../../core/data/repository/base_repository.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/launch_result_model.dart';
import '../../domain/repositories/launch_repository.dart';

class LaunchRepositoryImpl extends BaseRepository implements LaunchRepository {
  final http.Client _client;

  LaunchRepositoryImpl({
    required http.Client client,
    required super.networkInfo,
  }) : _client = client;

  @override
  Future<Either<Failure, LaunchResultModel>> fetchLaunchResult() async {
    return checkNetworkAndDoRequest(
      remoteRequest: () async {
        final response = await _client
            .get(Uri.parse(ApiConstants.launchUrl))
            .timeout(ApiConstants.requestTimeout);

        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final result = data['result'] as String;

        return LaunchResultModel(result: result);
      },
    );
  }
}
