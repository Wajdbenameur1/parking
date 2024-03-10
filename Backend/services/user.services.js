const UserModel= require('../model/user.model');
const jwt= require('jsonwebtoken');
class UserService{
  static async findUserByEmail(email) {
    try {
      return await UserModel.findOne({ email });
    } catch (error) {
      throw error;
    }
  }
  
  static async registerUser(username , email ,password){
    try{
      const createUser= new UserModel({username,email,password});
      return await createUser.save();

    }catch(err){
      throw err;
    }
  }
  static async checkuser(email){
    try{
      return await UserModel.findOne({email});

    }
    catch(error){
      throw error;
    
    }
  }
  static async generateToken(tokenData,secretkey,jwt_expire){
  return jwt.sign(tokenData,secretkey,{expiresIn:jwt_expire});
  }
  static async registerUserViaFacebook(id, displayName, provider) {
    try {
      // Check if the user already exists in the database
      const existingUser = await UserModel.findOne({ accountId: id, provider: 'facebook' });
      if (existingUser) {
        console.log('Facebook User already exists in the database..');
        return existingUser;
      }
      const newUser = new UserModel({
        accountId: id,
        name: displayName,
        provider: provider
      });
      return await newUser.save();
    } catch (error) {
      throw error;
    }
  }
  // user.controller.js

// Importer le service utilisateur




  
}

module.exports = UserService;