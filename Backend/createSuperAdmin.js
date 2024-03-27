const mongoose = require('mongoose');
const bcrypt = require('bcrypt');
const db = require('../config/db');
const sAdminModel = require('./superAdminModel'); // Assuming your model file is named 'superAdminModel.js'

// Define the email and password for the super admin user
const superAdminData = {
  email: 'superadmin@example.com',
  password: 'superadminpassword',
  session: 'Superadmin'
};

// Create a new instance of the super admin model with the provided data
const superAdmin = new sAdminModel(superAdminData);

// Save the super admin data to the database
superAdmin.save()
  .then(savedSuperAdmin => {
    console.log('Super admin data saved successfully:', savedSuperAdmin);
  })
  .catch(error => {
    console.error('Error saving super admin data:', error);
  });
