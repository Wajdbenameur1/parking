const UserService = require("../services/user.services");
const bcrypt = require('bcrypt');
const UserModel = require('../model/user.model');
const config = require('../config/config');


exports.register = async(req,res,next)=>{
  try{
    const{username,email,password} = req.body;
    const successRes = await UserService.registerUser(username,email,password);
    res.json({status:true,success:"User Registered Successfully"});

  }catch(error){
    throw error
  }
}
exports.login = async(req,res,next)=>{
  try{
    const{email,password} = req.body;
    const user = await UserService.checkuser(email);
    console.log("............user..........",user);
    if(!user){
      return res.status(401).json({ message: "Email or password is incorrect" });
    }
    const isMatch = await user.comparePassword(password);
    if(!isMatch){
      return res.status(401).json({ message: "Email or password is incorrect" });
    }
    let tokenData= {_id:user._id};
    const userData = {
      _id: user._id,
      username: user.username,
      email: user.email
    };
    const token= await UserService.generateToken(tokenData,config.secretKey,'1000000000000000h');
    res.status(200).json({status:true,token:token})
  }catch(error){
    console.error(error);
    res.status(500).json({ message: "Internal server error" });
  }
};
exports.resetPassword = async (req, res) => {
  try {
    const { email, newPassword } = req.body;

    // Vérifier si l'utilisateur existe
    const user = await UserModel.findOne({ email });
    if (!user) {
      return res.status(404).json({ message: "User not found" });
    }

    // Vérifier si le nouveau mot de passe est valide
    if (!newPassword) {
      return res.status(400).json({ message: "New password is required" });
    }

    // Générer un sel pour le hachage du mot de passe
    const salt = await bcrypt.genSalt(10);

    // Hasher le nouveau mot de passe avec le sel généré
    const hashedPassword = await bcrypt.hash(newPassword, salt);

    // Mettre à jour le mot de passe dans la base de données
    user.password = hashedPassword;
    await user.save();

    res.status(200).json({ status: true, message: "Password reset successfully" });
  } catch (error) {
    console.error(error);
    res.status(500).json({ message: "Internal server error" });
  }
};
exports.getUserInfo = async (req, res, next) => {
  try {
    const userId = req.user._id; // Récupérer l'ID de l'utilisateur à partir du token JWT
    const user = await UserService.findUserById(userId); // Utiliser le service pour rechercher l'utilisateur par ID

    if (!user) {
      return res.status(404).json({ message: "User not found" });
    }

    // Retourner les données de l'utilisateur
    res.status(200).json({ username: user.username, email: user.email });
  } catch (error) {
    console.error(error);
    res.status(500).json({ message: "Internal server error" });
  }
};



