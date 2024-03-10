const UserService = require("../services/user.services");
const bcrypt = require('bcrypt');
const UserModel = require('../model/user.model'); // Assurez-vous que le chemin est correct
exports.register = async(req,res,next)=>{
  try{
    const{username,email,password} = req.body;
    const successRes = await UserService.registerUser(username,email,password);
    res.json({status:true,success:"User Registered Successfully"});

  }catch(error){
    throw error
  }
}

exports.registerViaFacebook = async (req, res, next) => {
  try {
    const { id, displayName, provider } = req.user;
    const existingUser = await User.findOne({ accountId: id, provider: 'facebook' });
    if (existingUser) {
      console.log('Facebook User already exists in the database..');
      return res.redirect('/auth/facebook/success');
    }
    const newUser = new User({ accountId: id, name: displayName, provider: provider });
    await newUser.save();
    res.redirect('/auth/facebook/success');
  } catch (error) {
    console.error(error);
    res.status(500).json({ message: "Internal server error" });
  }
};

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
    const token= await UserService.generateToken(tokenData,"secretkey",'1h');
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

