const app = require("./app");
const http = require('http').createServer(app);
const socketIo = require('socket.io');
const kafka = require('kafka-node');
const nodemailer = require('nodemailer');
const { initializeProducer } = require('./Kafka/producerController');
const consumerController = require('./Kafka/consumerController'); // Importez le module du consommateur Kafka
require('dotenv').config();


const io = require('socket.io')(http, {
  cors: {
    origin: '*',
  },
});

const PORT = 3012;
const transporter = nodemailer.createTransport({
  service: 'gmail',
  auth: {
    user: 'benameur808@gmail.com',
    pass: 'pbpw bunv btug tuds'
  }
});
app.post('/send-email', (req, res) => {
  const { email, password } = req.body;

  const mailOptions = {
    from: 'benameur808@gmail.com',
    to: email,
    subject: 'Votre mot de passe',
    text: `Cher(e) garde,\n Vous avez été ajouté à notre plateforme. Voici votre informations de connexion :\n Votre adresse e-mail:${email}\nVotre mot de passe est : ${password}\nCodialement,`
  };

  transporter.sendMail(mailOptions, function(error, info){
    if (error) {
      console.log(error);
      res.status(500).send('Erreur lors de l\'envoi de l\'e-mail');
    } else {
      console.log('Email envoyé: ' + info.response);
      res.status(200).send('E-mail envoyé avec succès');
    }
  });
});
app.post('/send', (req, res) => {
  const { email, password } = req.body;

  const mailOptions = {
    from: 'benameur808@gmail.com',
    to: email,
    subject: 'Votre mot de passe',
    text: `Cher(e) Gestionnaire de parking,\n\n Vous avez été ajouté à notre plateforme.\n\n Voici votre informations de connexion :\n Votre adresse e-mail:${email}\nVotre mot de passe est : ${password}\n\nCodialement,`
  };

  transporter.sendMail(mailOptions, function(error, info){
    if (error) {
      console.log(error);
      res.status(500).send('Erreur lors de l\'envoi de l\'e-mail');
    } else {
      console.log('Email envoyé: ' + info.response);
      res.status(200).send('E-mail envoyé avec succès');
    }
  });
});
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

//consumerController(io);

const port =3000;
app.get("/",(req,res)=>{
  res.send("Hello world,,,,,,mmmm");
})

app.listen(port,()=>{
    console.log(`Server Listening on Port http://localhost:${port}`);
})
