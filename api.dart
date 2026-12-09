import 'dart:convert';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_router/shelf_router.dart';

void main() async {
  final app = Router();
  app.get('/', (Request request) {
    return Response.ok(
      jsonEncode({'mensagem': 'API InfoStock funcionando!'}),
      headers: {'Content-Type': 'application/json'},
    );
  });

  final handler = Pipeline().addMiddleware(logRequests()).addHandler(app);

  final server = await shelf_io.serve(handler, 'localhost', 8080);

  print('API InfoStock iniciada!');
  print('Servidor rodando em http://localhost:${server.port}');
}
