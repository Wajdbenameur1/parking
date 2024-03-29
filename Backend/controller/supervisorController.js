const bcrypt = require('bcrypt');
const jwt = require('jsonwebtoken');
const Supervisor = require('../model/supervisor');
const ObjectId = require('mongoose').Types.ObjectId;

// Supervisor Login
exports.logins = async (req, res) => {
    try {
        const { email, password, userType } = req.body;

        // Check if all required fields are provided
        if (!email || !password || !userType) {
            return res.status(400).json({ error: "Please provide email, password, and user type" });
        }

        // Find the supervisor based on email
        const supervisor = await Supervisor.findOne({ email });

        // If supervisor not found or user type is not matching, return error
        if (!supervisor || supervisor.session !== userType) {
            return res.status(401).json({ error: "Incorrect email, password, or user type" });
        }

        // Compare the provided password with the hashed password stored in the database
        const isPasswordMatch = await bcrypt.compare(password, supervisor.password);

        // If password doesn't match, return error
        if (!isPasswordMatch) {
            return res.status(401).json({ error: "Incorrect email, password, or user type" });
        }

        // If everything is correct, send success response
        res.status(200).json({ message: "Login successful" });
    } catch (error) {
        console.error("Error during login:", error);
        res.status(500).json({ error: "Internal server error" });
    }
};

// List all Supervisors
exports.listSupervisors = (req, res) => {
    Supervisor.find({})
        .exec(function(err, supervisors) {
            if (err) {
                console.error("Error while fetching supervisors:", err);
                return res.status(500).json({ error: "Internal server error" });
            } else {
                res.json(supervisors);
            }
        });
};

// Get Supervisor by ID
exports.getSupervisorById = (req, res) => {
    Supervisor.findById(req.params.id)
        .exec(function(err, supervisor) {
            if (err) {
                console.error("Error while fetching supervisor by ID:", err);
                return res.status(500).json({ error: "Internal server error" });
            } else {
                if (!supervisor) {
                    return res.status(404).send(`Supervisor not found with ID: ${req.params.id}`);
                }
                res.json(supervisor);
            }
        });
};

// Delete Supervisor by ID
exports.deleteSupervisorById = (req, res) => {
    if (!ObjectId.isValid(req.params.id)) {
        return res.status(400).send(`Invalid ID: ${req.params.id}`);
    }

    Supervisor.findByIdAndRemove(req.params.id, (err, deletedSupervisor) => {
        if (err) {
            console.error("Error while deleting supervisor:", err);
            return res.status(500).json({ error: "Internal server error" });
        }
        
        if (!deletedSupervisor) {
            return res.status(404).send(`Supervisor not found with ID: ${req.params.id}`);
        }

        res.json(deletedSupervisor);
    });
};
