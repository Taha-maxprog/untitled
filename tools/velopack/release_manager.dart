#!/usr/bin/env dart
import 'dart:io';

void main(List<String> args) async {
  final buildTarget = args.contains('--build')
      ? args[args.indexOf('--build') + 1]
      : 'windows';
  final version = args.contains('--version')
      ? args[args.indexOf('--version') + 1]
      : '0.1.0';

  print('Velopack Release Manager - target: $buildTarget, version: $version');

  // Example: run flutter build for the selected target
  final buildCommand = 'flutter';
  final buildArgs = ['build', buildTarget];

  final result = await Process.run(buildCommand, buildArgs);
  stdout.write(result.stdout);
  stderr.write(result.stderr);

  if (result.exitCode != 0) {
    print('Build failed with exit code ${result.exitCode}');
    exit(result.exitCode);
  }

  // Package artifact (simple zip)
  final artifactsDir = Directory('build/$buildTarget');
  if (!await artifactsDir.exists()) {
    print('Artifacts not found at ${artifactsDir.path}');
    exit(1);
  }

  final zipName = 'prompt_pocket_$version\_$buildTarget.zip';
  final zipResult = await Process.run('powershell', [
    '-NoProfile',
    '-Command',
    "Compress-Archive -Path '${artifactsDir.path}/*' -DestinationPath '$zipName' -Force"
  ]);
  stdout.write(zipResult.stdout);
  stderr.write(zipResult.stderr);
  if (zipResult.exitCode == 0) {
    print('Packaged: $zipName');
  } else {
    print('Packaging failed');
  }

  print('Done.');
}
