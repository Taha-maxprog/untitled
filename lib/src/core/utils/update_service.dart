import 'dart:convert';
import 'dart:io';

import '../../config/app_info.dart';

class UpdateInfo {
  final String latestVersion;
  final String releaseName;
  final String body;
  final String htmlUrl;
  final String assetUrl;
  final DateTime publishedAt;

  UpdateInfo({
    required this.latestVersion,
    required this.releaseName,
    required this.body,
    required this.htmlUrl,
    required this.assetUrl,
    required this.publishedAt,
  });

  bool isNewerThan(String currentVersion) {
    return _compareVersions(latestVersion, currentVersion) > 0;
  }

  static int _compareVersions(String a, String b) {
    final aParts = a.split('.').map(int.tryParse).map((v) => v ?? 0).toList();
    final bParts = b.split('.').map(int.tryParse).map((v) => v ?? 0).toList();
    final length = aParts.length > bParts.length ? aParts.length : bParts.length;
    for (var i = 0; i < length; i++) {
      final aPart = i < aParts.length ? aParts[i] : 0;
      final bPart = i < bParts.length ? bParts[i] : 0;
      if (aPart != bPart) return aPart.compareTo(bPart);
    }
    return 0;
  }

  factory UpdateInfo.fromGithubJson(Map<String, dynamic> json) {
    final assets = (json['assets'] as List<dynamic>?) ?? [];
    final assetUrl = _resolveAssetUrl(assets);
    return UpdateInfo(
      latestVersion: (json['tag_name'] as String?)?.replaceAll('v', '') ?? '',
      releaseName: json['name'] as String? ?? 'New release',
      body: json['body'] as String? ?? '',
      htmlUrl: json['html_url'] as String? ?? githubLatestReleasePageUrl,
      assetUrl: assetUrl,
      publishedAt: DateTime.tryParse(json['published_at'] as String? ?? '') ?? DateTime.now(),
    );
  }

  static String _resolveAssetUrl(List<dynamic> assets) {
    if (assets.isEmpty) return githubLatestReleasePageUrl;
    final platformTag = Platform.isWindows
        ? 'windows'
        : Platform.isMacOS
            ? 'macos'
            : Platform.isLinux
                ? 'linux'
                : '';
    for (final asset in assets.cast<Map<String, dynamic>>()) {
      final name = (asset['name'] as String?)?.toLowerCase() ?? '';
      if (platformTag.isNotEmpty && name.contains(platformTag)) {
        return asset['browser_download_url'] as String? ?? githubLatestReleasePageUrl;
      }
    }
    return assets.first['browser_download_url'] as String? ?? githubLatestReleasePageUrl;
  }
}

class UpdateService {
  Future<UpdateInfo?> fetchLatestRelease() async {
    if (githubRepoOwner.contains('your-')) {
      return null;
    }
    final uri = Uri.parse(githubLatestReleaseApiUrl);
    final httpClient = HttpClient();
    try {
      final request = await httpClient.getUrl(uri);
      request.headers.set(HttpHeaders.acceptHeader, 'application/vnd.github+json');
      request.headers.set(HttpHeaders.userAgentHeader, appName);
      final response = await request.close();
      if (response.statusCode != 200) {
        return null;
      }
      final responseBody = await response.transform(utf8.decoder).join();
      final json = jsonDecode(responseBody) as Map<String, dynamic>;
      return UpdateInfo.fromGithubJson(json);
    } finally {
      httpClient.close(force: true);
    }
  }
}
