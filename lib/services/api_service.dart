import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../constants.dart';

class ApiService {
  // ─── Auth ───────────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> studentSignup({
    required String name,
    required String email,
    required String password,
  }) async {
    final res = await http.post(
      Uri.parse('$baseUrl/api/auth/student/signup'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> studentLogin({
    required String email,
    required String password,
  }) async {
    final res = await http.post(
      Uri.parse('$baseUrl/api/auth/student/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> vendorLogin({
    required String email,
    required String password,
  }) async {
    final res = await http.post(
      Uri.parse('$baseUrl/api/auth/vendor/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    return jsonDecode(res.body);
  }

  // ─── Token helpers ──────────────────────────────────────────────────────────

  static Future<void> saveToken(String token, String role) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
    await prefs.setString('role', role);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  static Future<String?> getRole() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('role');
  }

  static Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('role');
  }

  static Future<Map<String, String>> _authHeaders() async {
    final token = await getToken();
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  // ─── Student ────────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> getStudentProfile() async {
    final res = await http.get(
      Uri.parse('$baseUrl/api/student/profile'),
      headers: await _authHeaders(),
    );
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> getWallet() async {
    final res = await http.get(
      Uri.parse('$baseUrl/api/student/wallet'),
      headers: await _authHeaders(),
    );
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> rechargeWallet(double amount) async {
    final res = await http.post(
      Uri.parse('$baseUrl/api/student/wallet/recharge'),
      headers: await _authHeaders(),
      body: jsonEncode({'amount': amount}),
    );
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> getTransactions() async {
    final res = await http.get(
      Uri.parse('$baseUrl/api/student/wallet/transactions'),
      headers: await _authHeaders(),
    );
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> getStudentOrders() async {
    final res = await http.get(
      Uri.parse('$baseUrl/api/student/orders'),
      headers: await _authHeaders(),
    );
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> placeOrder(
      List<Map<String, dynamic>> items) async {
    final res = await http.post(
      Uri.parse('$baseUrl/api/student/orders'),
      headers: await _authHeaders(),
      body: jsonEncode({'items': items}),
    );
    return jsonDecode(res.body);
  }

  // ─── Menu ───────────────────────────────────────────────────────────────────

  static Future<List<dynamic>> getMenu() async {
    final res = await http.get(
      Uri.parse('$baseUrl/api/menu'),
      headers: await _authHeaders(),
    );
    final data = jsonDecode(res.body);
    if (data is List) return data;
    return data['items'] ?? [];
  }

  // ─── Vendor ─────────────────────────────────────────────────────────────────

  static Future<List<dynamic>> getVendorOrders() async {
    final res = await http.get(
      Uri.parse('$baseUrl/api/vendor/orders'),
      headers: await _authHeaders(),
    );
    final data = jsonDecode(res.body);
    if (data is List) return data;
    return data['orders'] ?? [];
  }

  static Future<Map<String, dynamic>> updateOrderStatus(
      String orderId, String status) async {
    final res = await http.put(
      Uri.parse('$baseUrl/api/vendor/orders/$orderId/status'),
      headers: await _authHeaders(),
      body: jsonEncode({'status': status}),
    );
    return jsonDecode(res.body);
  }

  static Future<List<dynamic>> getVendorMenu() async {
    final res = await http.get(
      Uri.parse('$baseUrl/api/vendor/menu'),
      headers: await _authHeaders(),
    );
    final data = jsonDecode(res.body);
    if (data is List) return data;
    return data['items'] ?? [];
  }

  static Future<Map<String, dynamic>> addMenuItem(
      String name, double price) async {
    final res = await http.post(
      Uri.parse('$baseUrl/api/vendor/menu'),
      headers: await _authHeaders(),
      body: jsonEncode({'name': name, 'price': price}),
    );
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> deleteMenuItem(String itemId) async {
    final res = await http.delete(
      Uri.parse('$baseUrl/api/vendor/menu/$itemId'),
      headers: await _authHeaders(),
    );
    return jsonDecode(res.body);
  }
}