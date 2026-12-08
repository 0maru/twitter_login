import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:twitter_login/src/utils.dart';

void main() {
  test(
    'sends the OAuth reference signature and decodes the HTTP response',
    () async {
      // OAuth Core 1.0a, Appendix A.5, supplies the request and signature.
      const url =
          'http://photos.example.net/photos?file=vacation.jpg&size=original';
      final client = MockClient((request) async {
        expect(request.method, 'GET');
        expect(request.url, Uri.parse(url));
        expect(
          request.headers['Authorization'],
          contains('oauth_signature="tR3%2BTy81lMeYAr%2FFid0kMTYa%2FWM%3D"'),
        );
        return http.Response('{"id":42}', 200);
      });

      final response = await http.runWithClient(
        () => httpGet(
          url,
          authHeader: {
            'oauth_consumer_key': 'dpf43f3p2l4k3l03',
            'oauth_token': 'nnch734d00sl2jdk',
            'oauth_signature_method': 'HMAC-SHA1',
            'oauth_timestamp': '1191242096',
            'oauth_nonce': 'kllo9940pd9333jh',
            'oauth_version': '1.0',
          },
          apiKey: 'dpf43f3p2l4k3l03',
          apiSecretKey: 'kd94hf93k423kf44',
          tokenSecret: 'pfkkdhi9sl3r4s00',
        ),
        () => client,
      );

      expect(response, {'id': 42});
    },
  );
}
