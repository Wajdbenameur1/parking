// ignore_for_file: avoid_print, library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class ChatPage extends StatefulWidget {
  final dynamic token;

  const ChatPage({Key? key, required this.token}) : super(key: key);

  @override
  _ChatPageState createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  List<String> _messages = [];
  late io.Socket socket;
  late SharedPreferences _prefs;
  late String _userId;
  late String name;
  late String _storageKey;

  @override
  void initState() {
    super.initState();
    initializeSocket();
    initializeStorage();
    Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);
    print(widget.token);

    print(jwtDecodedToken);

    name = jwtDecodedToken['username']; // Utilisez la clé correcte pour extraire le nom d'utilisateur
  }

  void initializeSocket() {
    socket = io.io('http://192.168.56.99:3066/', <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false
    });
    socket.connect();

    socket.off('new message');
    socket.on('new message', (data) {
      setState(() {
        _messages.add('$name: ${data['message']}'); // Utilisez le nom d'utilisateur au lieu de l'ID
      });
      saveMessages();
    });
    socket.onConnect((_) {
      socket.emit('userConnected', _userId);
    });
  }

  Future<void> initializeStorage() async {
    _prefs = await SharedPreferences.getInstance();
    Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);
    _userId = jwtDecodedToken['_id'];
    _storageKey = 'chat_messages_$_userId';

    if (_prefs.containsKey(_storageKey)) {
      setState(() {
        _messages = _prefs.getStringList(_storageKey)!;
      });
    }
  }

  Future<void> saveMessages() async {
    await _prefs.setStringList(_storageKey, _messages);
  }

  void _sendMessage() {
  if (_controller.text.isNotEmpty) {
    socket.emit('userMessage', {
      'senderId':_userId,
      'senderName': name, // Utilisez le nom d'utilisateur comme expéditeur
      'message': _controller.text,
    });
    _controller.clear();
  }
}

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        title: const Text('Chat'),
        backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                String message = _messages[index];
                return ListTile(
                  title: Text(message),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Enter your message...',
                    ),
                  ),
                ),
                const SizedBox(width: 8.0),
                ElevatedButton(
                  onPressed: _sendMessage,
                  child: const Text('Send'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
