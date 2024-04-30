const mongoose = require('mongoose');
const db = require('../config/db');
const Schema = mongoose.Schema;

const parkingPlaceSchema = new Schema({
  floorIndex: String,
  row: Number,
  column: Number,
  name: String, // Nom de la place
  status: Boolean, // Statut de la place
  code: String, // ID du capteur LoRaWAN
});

const parkingFloorSchema = new Schema({
  floorIndex: String,
  rows: Number,
  columns: Number,
  parkingData: [[Boolean]],
  places: [parkingPlaceSchema] // Ajout des données des places
});

const parkingSchema = new Schema({
  name: {
    type: String,
    required: true,
    unique:true,
  },
  longitude: {
    type: String,
    required: true
  },
  latitude: {
    type: String,
    required: true
  },
  admin: {
    type: String,
    required: true,
  },
  price: {
    type: Number,
    required: true,
    min: 0
  },
  description: String,
  imageUrl: String,
  floors: [parkingFloorSchema] ,
  selectedPlacesCount: {
    type: Number,
    default: 0
  }
});

const Parking = db.model('Parking', parkingSchema);

module.exports = Parking;
