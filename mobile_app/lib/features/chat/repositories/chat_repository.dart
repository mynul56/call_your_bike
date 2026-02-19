import 'package:socket_io_client/socket_io_client.dart' as io;

class ChatRepository {
  late io.Socket socket;

  void connect(String bookingId) {
    // Replace with your actual backend URL
    socket = io.io('http://10.0.2.2:3000', <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false,
    });

    socket.connect();

    socket.onConnect((_) {
      // print('Connected to Socket.IO');
      socket.emit('joinRoom', bookingId);
    });

    socket.onDisconnect((_) {
      // print('Disconnected');
    });
  }

  void sendMessage(String content, String senderId, String bookingId) {
    socket.emit('sendMessage', {
      'content': content,
      'senderId': senderId,
      'bookingId': bookingId,
    });
  }

  void listenToMessages(Function(dynamic) onMessage) {
    socket.on('newMessage', (data) {
      onMessage(data);
    });
  }

  void dispose() {
    socket.dispose();
  }
}
