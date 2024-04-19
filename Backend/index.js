const app = require("./app");
const http = require('http').createServer(app);
const io = require('socket.io')(http, {
  cors: {
    origin: '*',
  },
});

const PORT = 3066;

// Stocker les IDs des utilisateurs connectés
let connectedUsers = {};

io.on('connection', (socket) => {
  console.log('A user connected');

  // Lorsqu'un utilisateur envoie un message
  socket.on('userMessage', (data) => {
    console.log('User Message received:', data.senderName+ ':' + data.message);
    // Envoyer le message à tous les administrateurs connectés
    io.emit('new message', { senderId: data.sendserId,senderName:data.senderName, message: data.message });
  });

  // Lorsqu'un administrateur envoie un message à un utilisateur spécifique
  socket.on('adminMessage', (data) => {
    console.log('Admin Message received:', data.message);
    const recipientId = data.recipientId;
    const recipientSocket = connectedUsers[recipientId];
    if (recipientSocket) {
      recipientSocket.emit('new message', { sender: 'Admin', message: data.message });
    } else {
      console.log('Recipient user not found');
    }
  });

  // Enregistrer l'ID de l'utilisateur connecté
  socket.on('userConnected', (userId) => {
    connectedUsers[userId] = socket;
  });

  // Supprimer l'ID de l'utilisateur lorsqu'il se déconnecte
  socket.on('disconnect', () => {
    console.log('User disconnected');
    for (const [key, value] of Object.entries(connectedUsers)) {
      if (value === socket) {
        delete connectedUsers[key];
        break;
      }
    }
  });
});

http.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});

const port =3000;
app.get("/",(req,res)=>{
  res.send("Hello world,,,,,,mmmm");
})

app.listen(port,()=>{
    console.log(`Server Listening on Port http://localhost:${port}`);
})
