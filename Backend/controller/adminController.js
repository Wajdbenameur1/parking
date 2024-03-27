
const jwt = require('jsonwebtoken');
const Admin = require('../model/admin');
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

        localStorage.setItem('am', 'yes');
        const token = jwt.sign({ userId: user._id }, jwtkey);
        res.status(200).send({ user, token });
    } catch (error) {
          console.error("Error during login:", error);
          res.status(500).json({ error: "Internal server error" });
      }
  };


//Liste des Admins
exports.list = async (req, res) => {
  Admin.find({})
      .exec(function(err, lisP) {
          if (err) {
              console.log("err");
          } else {
              res.json(lisP);
          }
      });
};
//Supprimer Admin
exports.delete = async (req, res) => {
  if (!ObjectId.isValid(req.params.id))
      return res.status(400).send(`No record with given id : ${req.params.id}`);

  Admin.findByIdAndRemove(req.params.id, (err, doc) => {
      if (!err) { res.send(doc); } else { console.log('Error in Employee Delete :' + JSON.stringify(err, undefined, 2)); }
  });
};



