const mongoose= require('mongoose');
const bcrypt = require("bcrypt");
const db= require('../config/db');
const {Schema}= mongoose;
const userSchema = new Schema({
  email:{
    type:String,
    lowercase:true,
    required:true,
    unique:true,
  },
  password:{
    type:String,
    required:true,

  }
});
userSchema.pre('save',async function(){
  var user=this;
  const salt = await(bcrypt.genSalt(10));
  const hashpass= await bcrypt.hash(user.password,salt);
  user.password= hashpass;

});
userSchema.methods.comparePassword= async function(userPassword){
  try {
    const isMatch= await bcrypt.campare(userPassword,this.password,salt);
    
  } catch (error) {
    
  }
}
const UserModel=db.model('user',userSchema);
module.exports = UserModel;