const Parking = require('../model/parking.model');
const SupervisorModel = require('../model/supervisor');
const jwt = require('jsonwebtoken');
const Admin = require('../model/admin'); // Adjust the file path as per your project structure

class SupervisorService {
  static async findSupervisorByEmail(email) {
    try {
      return await SupervisorModel.findOne({ email });
    } catch (error) {
      throw error;
    }
  }

  static async checkSupervisor(email) {
    try {
      return await SupervisorModel.findOne({ email });
    } catch (error) {
      throw error;
    }
  }

  static async generateToken(tokenData, secretKey, jwtExpire) {
    return jwt.sign(tokenData, secretKey, { expiresIn: jwtExpire });
  }

  static async findSupervisorById(supervisorId) {
    try {
      return await SupervisorModel.findById(supervisorId);
    } catch (error) {
      throw error;
    }
  }

  static async addParking(userId, name, longitude, latitude, admin, price, floors, description, imageUrl) {
    try {
      console.log('Supervisor ID:', userId); // Log the supervisorId
      const supervisor = await SupervisorModel.findById(userId);
      
      if (!supervisor) {
        throw new Error('Supervisor not found');
      }
  
      const newParking = new Parking({
        name,
        longitude,
        latitude,
        admin,
        supervisor: userId, // Save supervisor ID directly to the supervisor field
        price,
        description,
        imageUrl,
        floors,
        selectedPlacesCount: 0
      });
  
      const savedParking = await newParking.save(); // Save the new parking and get the result
      
      return { 
        message: 'Parking added successfully',
        parkingId: savedParking._id // Return the parking ID
      };
    } catch (error) {
      throw error;
    }
  }

static async addAdmin(supervisorId, email, password) { // corrected function name
  try {
    console.log('Supervisor ID:', supervisorId); // Log the supervisorId
    const supervisor = await SupervisorModel.findById(supervisorId);
    
    if (!supervisor) {
      throw new Error('Supervisor not found');
    }

    const admin = new Admin({
      email,
      password,
      supervisor: supervisorId, // Save supervisor ID directly to the supervisor field
    });

    const savedAdmin = await admin.save();
    return { 
      message: 'Admin added successfully',
      email: savedAdmin.email // Return the email
    };
  } catch (error) {
    throw error;
  }
}
}

module.exports = SupervisorService;
