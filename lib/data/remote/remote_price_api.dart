import 'dart:convert';
import 'package:http/http.dart' as http;

class RemotePriceApi {
  final String baseUrl;
  final String apiKey;

  RemotePriceApi({
    required this.baseUrl,
    required this.apiKey,
  });

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'X-API-KEY': apiKey,
      };

  Future<void> postPrice({
    required String productName,
    required double price,
    required String supermarket,
    required String zone,
    required String observedAt, // yyyy-MM-dd
  }) async {
    if (baseUrl.isEmpty || !baseUrl.startsWith('http')) {
      throw Exception('Backend URL not configured');
    }
    
    final uri = Uri.parse('$baseUrl/v1/prices');
    final resp = await http.post(
      uri,
      headers: _headers,
      body: jsonEncode({
        "product_name": productName,
        "price": price,
        "supermarket": supermarket,
        "zone": zone,
        "observed_at": observedAt,
      }),
    );

    if (resp.statusCode < 200 || resp.statusCode >= 300) {
      throw Exception('POST /v1/prices failed: ${resp.statusCode} ${resp.body}');
    }
  }

  Future<Map<String, dynamic>?> getSocialStats({
    required String productName,
    required String zone,
  }) async {
    if (baseUrl.isEmpty || !baseUrl.startsWith('http')) {
      throw Exception('Backend URL not configured');
    }
    
    final uri = Uri.parse('$baseUrl/v1/prices/social').replace(
      queryParameters: {
        "product": productName,
        "zone": zone,
      },
    );

    final resp = await http.get(uri, headers: _headers);

    if (resp.statusCode != 200) {
      throw Exception('GET /v1/prices/social failed: ${resp.statusCode} ${resp.body}');
    }

    final data = jsonDecode(resp.body);
    if (data is Map<String, dynamic> && data.isNotEmpty) return data;
    return null;
  }

  Future<bool> health() async {
    if (baseUrl.isEmpty || !baseUrl.startsWith('http')) {
      return false;
    }
    
    final uri = Uri.parse('$baseUrl/health');
    final resp = await http.get(uri);
    return resp.statusCode == 200;
  }
}

