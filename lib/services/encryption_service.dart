import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class EncryptionService {
  static const _keyName = 'hm_aes_key';
  static final _storage = const FlutterSecureStorage();

  Future<encrypt.Key> _getKey() async {
    final stored = await _storage.read(key: _keyName);
    if (stored != null) {
      return encrypt.Key.fromBase64(stored);
    }

    final random = Random.secure();
    final bytes = List<int>.generate(32, (_) => random.nextInt(256));
    final key = encrypt.Key(Uint8List.fromList(bytes));
    await _storage.write(key: _keyName, value: key.base64);
    return key;
  }

  Future<String> encryptText(String plainText) async {
    final key = await _getKey();
    final iv = encrypt.IV.fromSecureRandom(16);
    final encrypter = encrypt.Encrypter(encrypt.AES(key));
    final encrypted = encrypter.encrypt(plainText, iv: iv);
    return jsonEncode({'iv': iv.base64, 'data': encrypted.base64});
  }

  Future<String> decryptText(String payload) async {
    final data = jsonDecode(payload) as Map<String, dynamic>;
    final key = await _getKey();
    final encrypter = encrypt.Encrypter(encrypt.AES(key));
    final iv = encrypt.IV.fromBase64(data['iv'] as String);
    final encrypted = encrypt.Encrypted.fromBase64(data['data'] as String);
    return encrypter.decrypt(encrypted, iv: iv);
  }
}
