// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;
import 'package:shared_preferences/shared_preferences.dart';

class ChatPageAdmin extends StatefulWidget {
  const ChatPageAdmin({Key? key}) : super(key: key);

  @override
  _ChatPageAdminState createState() => _ChatPageAdminState();
}

class _ChatPageAdminState extends State<ChatPageAdmin> {
  final TextEditingController _adminController = TextEditingController();
  List<String> _userMessages = [];
  List<String> _adminMessages = [];
  late io.Socket socket;

  @override
  void initState() {
    super.initState();
    initializeSocket();
    loadMessages();
  }

  void initializeSocket() {
    socket = io.io('http://192.168.56.99:3066/', <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false
    });
    socket.connect();

    socket.on('new message', (data) {
      setState(() {
        String senderId = data['senderId'];
        String senderName = data['senderName'];
        String message = data['message'];
        if (senderName != 'Admin') {
          _userMessages
              .add('$senderName: $message'); // Ajouter le nom de l'utilisateur
        } else {
          _adminMessages.add(message);
          saveMessages(); // Enregistrer les messages de l'administrateur dans le stockage local
        }
      });
    });
  }

  Future<void> loadMessages() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _adminMessages = prefs.getStringList('admin_messages') ?? [];
    });
  }

  void _sendAdminMessage() {
    if (_adminController.text.isNotEmpty) {
      String message = _adminController.text;
      socket.emit('adminMessage', {'message': message});
      _adminMessages.add('Admin: $message');
      _adminController.clear();
      saveMessages();
    }
  }

  Future<void> saveMessages() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('admin_messages', _adminMessages);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'Admin Chat',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        toolbarHeight: 70,
        shape: const UnderlineInputBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(10.0)),
        ),
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: ListView.builder(
              itemCount: _userMessages.length + _adminMessages.length,
              itemBuilder: (context, index) {
                if (index < _userMessages.length) {
                  return ListTile(
                    title: Text(
                      _userMessages[
                          index], // Afficher le message de l'utilisateur
                      style: const TextStyle(
                          color: Colors
                              .green), // Couleur verte pour les messages de l'utilisateur
                    ),
                  );
                } else {
                  int adminIndex = index - _userMessages.length;
                  return ListTile(
                    title: Text(
                      _adminMessages[
                          adminIndex], // Afficher le message de l'admin
                      style: const TextStyle(
                          color: Colors
                              .blue), // Couleur bleue pour les messages de l'admin
                    ),
                  );
                }
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: TextField(
                        controller: _adminController,
                        decoration: const InputDecoration(
                          hintText: 'Admin reply...',
                        ),
                      ),
                    ),
                    const SizedBox(width: 8.0),
                    ElevatedButton(
                      onPressed: _sendAdminMessage,
                      child: const Text('Reply'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    socket.dispose();
    super.dispose();
  }
}
