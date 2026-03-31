import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:tanuh_poc/src/app.dart';
import 'package:tanuh_poc/src/config/app_config.dart';
import 'package:tanuh_poc/src/data/local/local_data_sources.dart';
import 'package:tanuh_poc/src/data/remote/form_remote_data_source.dart';
import 'package:tanuh_poc/src/data/repository/form_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (Platform.isLinux || Platform.isWindows || Platform.isMacOS) {
    sqfliteFfiInit();
    sqflite.databaseFactory = databaseFactoryFfi;
  }

  final isarDataSource = await IsarLocalDataSource.create();
  final sqliteDataSource = await SqliteLocalDataSource.create();
  final remoteDataSource = FormRemoteDataSource(baseUrl: AppConfig.apiBaseUrl);
  final repository = FormRepository(
    isarLocalDataSource: isarDataSource,
    sqliteLocalDataSource: sqliteDataSource,
    remoteDataSource: remoteDataSource,
  );

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<FormRepository>.value(value: repository),
      ],
      child: const TanuhApp(),
    ),
  );
}
