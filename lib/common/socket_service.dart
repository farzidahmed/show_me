import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:web_socket_channel/status.dart' as status;
import 'package:web_socket_channel/web_socket_channel.dart';

class SocketService {
  static WebSocketChannel? channel;

  /// Connect to the WebSocket server for a given tripId
  static void connect(int tripId, Function(Map<String, dynamic>) onMessage) {
    final String? token = appData.read(kKeyAccessToken);
    if (token == null) {
      log("No access token found. Cannot connect to socket.");
      return;
    }

    final uri = Uri.parse(
      "ws://showme.softvencealpha.com/ws/trip/$tripId/chat/?token=$token",
    );

    channel = WebSocketChannel.connect(uri);

    channel!.stream.listen(
      (message) {
        log("📩 Received: $message");

        try {
          final data = json.decode(message);
          onMessage(data);
        } catch (e) {
          log("❌ Failed to parse message: $e");
        }
      },
      onError: (error) {
        log("❌ WebSocket Error: $error");
      },
      onDone: () {
        log("🔌 WebSocket Closed");
      },
    );
  }

  /// Send a message through the socket
  static void sendMessage(Map<String, dynamic> data) {
    try {
      if (channel != null) {
        channel!.sink.add(json.encode(data));
        log("📤 Sent: $data");
      } else {
        log("Socket not connected. Cannot send message.");
      }
    } catch (e, st) {
      log("Failed to send message: $e\n$st");
    }
  }

  /// Disconnect socket
  static void disconnect() {
    try {
      channel?.sink.close(status.normalClosure);
      log("Socket disconnected manually.");
    } catch (e, st) {
      log("Error while disconnecting socket: $e\n$st");
    }
  }
}
