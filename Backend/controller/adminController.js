
const jwt = require('jsonwebtoken');
const Admin = require('../model/admin');
const config = require('../config/config');
const ObjectId = require('mongoose').Types.ObjectId;

// Login Admin
exports.logina = async (req, res, next) => {
    try {
        const { email, password, userType } = req.body;

        if (!email || !password || !userType) {
            return res.status(422).send({ error: "Must provide email, password, and userType" });
        }

        const user = await Admin.findOne({ email });

        if (!user) {
            return res.status(422).send({ error: "Invalid email or password" });
        }

        const isPasswordMatch = await user.comparePassword(password);

        if (!isPasswordMatch) {
            return res.status(422).send({ error: "Invalid email or password" });
        }

        const secretKey = config.secretKey;
        const expiresIn = '1h'; // Token expiration time
        const token = jwt.sign({ _id: user._id, email: user.email }, secretKey, { expiresIn });
        res.status(200).json({ status: true, token: token });
    } catch (error) {
          console.error("Error during login:", error);
          res.status(500).json({ error: "Internal server error" });
      }
  };


//Liste des Admins
exports.list = async (req, res) => {
  try {
    const admins = await Admin.find({}).exec();
    res.json(admins);
  } catch (error) {
    console.error("Error while fetching admins:", error);
    res.status(500).json({ error: "Internal server error" });
  }
};

//Supprimer Admin
exports.delete = async (req, res) => {
  try {
    if (!ObjectId.isValid(req.params.id))
      return res.status(400).send(`No record with given id : ${req.params.id}`);

    const deletedAdmin = await Admin.findOneAndDelete({ _id: req.params.id });
    if (!deletedAdmin) {
      return res.status(404).send(`Admin not found with ID: ${req.params.id}`);
    }
    res.json(deletedAdmin);
  } catch (error) {
    console.error("Error while deleting admin:", error);
    res.status(500).json({ error: "Internal server error" });
  }
};


// Add Admin
exports.add = async (req, res) => {
  try {
    const { email, password } = req.body;

    if (!email || !password) {
        return res.status(422).send({ error: "Must provide email and password" });
    }

    const admin = new Admin({
      email,
      password,
      session: 'Admin' // Set the session to 'Admin' by default
    });

    await admin.save();

    res.status(201).send(admin);
  } catch (error) {
    console.error("Error while adding admin:", error);
    res.status(500).json({ error: "Internal server error" });
  }
};
exports.updateAdmin = async (req, res) => {
  const adminId = req.params.adminId;
  const { name, telephone, entreprise, postcode, job} = req.body;

  try {
    const admin = await Admin.findById(adminId);
    if (!admin) {
      return res.status(404).send('admin not found');
    }

    admin.name = name || admin.name;
    admin.telephone = telephone || admin.telephone;
    admin.entreprise = entreprise || admin.entreprise;
    admin.postcode = postcode || admin.postcode;
    admin.job = job || admin.job;

    await admin.save();

    res.send('Admin information updated successfully');
  } catch (error) {
    console.error('Error updating Admin information:', error);
    res.status(500).send('Internal Server Error');
  }
};




