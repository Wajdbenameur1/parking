const mongoose = require('mongoose');
const connection = mongoose.createConnection('mongodb+srv://wajf:azertyuiop@cluster0.gbgnpur.mongodb.net/parkingapp').on('open',()=>{
  console.log("MongoDb connected");
}).on('error',()=>{
  console.log("MongoDb connection error");
});
module.exports = connection;
