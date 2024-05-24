const mongoose = require('mongoose');
const bcrypt = require('bcrypt');

const { Schema } = mongoose;

const vehicleSchema = new Schema({
  type: String,
  num: String
});

const paymentSchema = new Schema({
  cardHolder: String,
  cardNumber: String,
  cardExpiry: String,
  cardCVC: String
});

const userSchema = new Schema({
  username: {
    type: String,
    required: true
  },
  email: {
    type: String,
    unique: true,
    lowercase: true,
    required: true
  },
  password: {
    type: String,
    required: true
  },
  numtel: {
    type: Number,
    default: ""
  },
  profilePhoto: {
    type: String,
    default: ""
  },
  vehicles: [vehicleSchema],
  payment: [paymentSchema],
}, { timestamps: true });

userSchema.pre('save', async function (next) {
  try {
    const user = this;
    if (!user.isModified('password')) return next();

    const salt = await bcrypt.genSalt(10);
    const hashpass = await bcrypt.hash(user.password, salt);
    user.password = hashpass;
    next();
  } catch (error) {
    return next(error);
  }
});

userSchema.methods.comparePassword = async function (userPassword) {
  try {
    const isMatch = await bcrypt.compare(userPassword, this.password);
    return isMatch;
  } catch (error) {
    return false;
  }
};

const UserModel = mongoose.model('User', userSchema);

module.exports = UserModel;
