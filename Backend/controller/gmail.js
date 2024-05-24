/*const fetch = require('node-fetch'); // Import fetch for making HTTP requests
const UserModel = require('../model/user.model');
const mongoose = require('mongoose');
const GOOGLE_TOKEN_INFO_URL = 'https://oauth2.googleapis.com/tokeninfo';

exports.googleAuth = async (req, res) => {
  console.log('Request body:', req.body); // Log the entire request body
  
  try {
    if (!req.body.accessToken) {
      throw new Error('Access token is required');
    }

    console.log('Received access token:', req.body.accessToken);

    // Verify the access token by sending a request to Google's token info endpoint
    const tokenInfoRes = await fetch(`${GOOGLE_TOKEN_INFO_URL}?access_token=${req.body.accessToken}`);
    const tokenInfo = await tokenInfoRes.json();

    if (!tokenInfo || tokenInfo.error) {
      throw new Error('Invalid Google access token');
    }

    const { email, name, sub: googleId } = tokenInfo;

    console.log('Google user info:', { email, name, googleId });
    console.log('MongoDB connection status:', mongoose.connection.readyState);

    let user = await UserModel.findOne({googleId}).maxTimeMS(30000); // Set timeout to 30 seconds


    if (!user) {
      // User doesn't exist, create a new user
      user = new UserModel({ googleId, email, username: name || 'Anonymous' });
      await user.save();
      console.log('Created new user:', user);
    } else {
      console.log('User already exists:', user);
    }

    const accessToken = jwt.sign({ userId: user._id }, "secretKey", { expiresIn: '1h' });

    res.json({ accessToken });
  } catch (error) {
    console.error('Error authenticating with Google:', error.message);

    if (error.message === 'Database connection is not ready') {
      res.status(500).json({ error: 'Internal Server Error: Database not connected' });
    } else if (error.message === 'Invalid Google access token') {
      res.status(400).json({ error: 'Invalid Google token' });
    } else {
      res.status(500).json({ error: 'Internal Server Error' });
    }
  }
};*/
