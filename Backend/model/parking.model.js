const mongoose = require('mongoose');
const db = require('../config/db');
const { Double } = require('mongodb');
const Schema = mongoose.Schema;

const parkingSchema = new Schema({
  name: {
    type: String,
    required: true
  },
  address: {
    type: String,
    required: true
  },
  places: {
    type: Number,
    required: true,
    min: 0
  },
  price: {
    type: Number,
    required: true,
    min: 0
  },
  description: String,
  imageUrl: String
});



const Parking = db.model('Parking', parkingSchema);

module.exports = Parking;
