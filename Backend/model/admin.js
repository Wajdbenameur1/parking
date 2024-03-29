const mongoose = require('mongoose');
const bcrypt = require('bcrypt');
const db = require('../config/db');
const Schema = mongoose.Schema;

const adminSchema = new Schema({
  email: {
      type: String,
      required: true,
      unique: true
  },
  password: {
      type: String,
      required: true
  },
  session: {
      type: String,
      enum: ['Superadmin', 'Supervisor', 'Admin'],
      default: 'Admin'
  },
});

adminSchema.pre('save', async function(next) {
  try {
      if (!this.isModified('password')) {
          return next();
      }
      const salt = await bcrypt.genSalt(10);
      const hash = await bcrypt.hash(this.password, salt);
      this.password = hash;
      next();
  } catch (error) {
      next(error);
  }
});

adminSchema.methods.comparePassword = async function(candidatePassword) {
  try {
      return await bcrypt.compare(candidatePassword, this.password);
  } catch (error) {
      return false;
  }
};

const adminModel = db.model('admin', adminSchema, 'admin');

module.exports = adminModel;