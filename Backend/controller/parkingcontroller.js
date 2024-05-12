const Parking = require('../model/parking.model');
const supervisorModel = require('../model/supervisor');
const SupervisorService = require("../services/supervisor.services");

exports.uploadImage = (req, res, next) => {
  if (!req.file) {
    return res.status(400).json({ error: 'No image uploaded' });
  }
  const imageUrl = req.file.path;
  res.status(200).json({ imageUrl });
};

exports.addParkingData = async (req, res) => {
  try {
    const { parkingId, floors, selectedPlacesCount } = req.body;
    
    console.log('parking data ', req.body);

    const parking = await Parking.findById(parkingId);
    if (!parking) {
      return res.status(404).json({ error: 'Parking not found' });
    }
    
    floors.forEach(floor => {
      const floorIndex = floor.floorIndex;
      const rows=floor.rows;
      const columns=floor.columns
      const parkingData = floor.parkingData;
      const places = floor.places.map(place => ({
        floorIndex,
        row: place.row,
        column: place.column,
        name: place.name,
        status: place.status,
        code: place.code,
        battery:place.battery
      }));

      parking.floors.push({ floorIndex,rows,columns, parkingData, places });
    });
    
    parking.selectedPlacesCount = selectedPlacesCount; // Enregistrer le nombre de places sélectionnées
    await parking.save();
    res.status(201).json({ message: 'Parking data added successfully' });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
};

exports.addParking = async (req, res) => {
  try {
    const { userId, name, longitude, latitude, admin, price, floors, description, imageUrl } = req.body;

    const newParking = await SupervisorService.addParking(userId, name, longitude, latitude, admin, price, floors, description, imageUrl);

    res.status(201).json(newParking);
  } catch (error) {
    console.error(error);
    res.status(500).json({ message: "Internal server error" });
  }
};

exports.getParkings = async (req, res) => {
  try {
     const { userId } = req.query; // Extract userId from the query parameters
     if (!userId) {
       return res.status(400).json({ message: 'User ID is required' });
     }
 
     // Assuming the supervisor model is correctly set up to find a supervisor by their ID
     const supervisor = await supervisorModel.findById(userId);
     if (!supervisor) {
       return res.status(404).json({ message: 'Supervisor not found' });
     }
 
     // Assuming you have a method to get parkings by supervisor ID
     // This is a placeholder for your actual logic to fetch parkings
     const parkings = await Parking.find({ supervisor: userId });
 
     res.status(200).json(parkings);
  } catch (error) {
     console.error(error);
     res.status(500).json({ message: 'Internal server error' });
  }
 };
 

exports.deleteParking = async (req, res) => {
  try {
    const parkingId = req.params.id;
    const deletedParking = await Parking.findByIdAndDelete(parkingId);
    if (!deletedParking) {
      return res.status(404).json({ error: 'Parking not found' });
    }
    res.status(200).json({ message: 'Parking deleted successfully' });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
};

exports.getParkingById = async (req, res) => {
  try {
    const parking = await Parking.findById(req.params.id);
    if (!parking) {
      return res.status(404).json({ msg: 'Parking not found' });
    }
    res.json(parking);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
};

exports.updateParking = async (req, res) => {
  const { name, longitude, latitude, admin, price, floors, description, selectedPlacesCount } = req.body;
  try {
    let parking = await Parking.findById(req.params.id);
    if (!parking) {
      return res.status(404).json({ msg: 'Parking not found' });
    }

    parking.name = name;
    parking.longitude = longitude;
    parking.latitude = latitude;
    parking.admin = admin;
    parking.price = price;
    parking.floors = floors; // Mettez à jour les détails des étages de parking
    parking.description = description;
    parking.selectedPlacesCount = selectedPlacesCount; // Mettez à jour le nombre de places sélectionnées

    if (req.file) {
      parking.imageUrl = req.file.path;
    }

    await parking.save();

    res.json({ message: 'Parking updated successfully' });
  } catch (error) {
     res.status(500).json({ error: error.message });
  }
 };
 

function calculateDistance(lat1, lon1, lat2, lon2) {
  const R = 6371;
  const dLat = (lat2 - lat1) * (Math.PI / 180);
  const dLon = (lon2 - lon1) * (Math.PI / 180);
  const a =
    Math.sin(dLat / 2) * Math.sin(dLat / 2) +
    Math.cos(lat1 * (Math.PI / 180)) *
      Math.cos(lat2 * (Math.PI / 180)) *
      Math.sin(dLon / 2) *
      Math.sin(dLon / 2);
  const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
  const distance = R * c;
  return distance;
};

exports.getParkingsNearby = async (req, res) => {
  try {
    const { lat, lng } = req.query; // User's location
    if (!lat || !lng) {
      return res.status(400).json({ error: 'Latitude and longitude are required' });
    }

    console.log('Received lat:', lat, 'lng:', lng);

    const parkings = await Parking.find({}, 'id name longitude latitude distance price imageURL selectedPlacesCount');

    console.log('Parkings before distance calculation:', parkings);

    // Calculate distance between user's location and each parking location
    const parkingsWithDistance = parkings.map(parking => {
      const distance = calculateDistance(
        parseFloat(lat),
        parseFloat(lng),
        parseFloat(parking.latitude),
        parseFloat(parking.longitude)
      );
      return { ...parking._doc, distance };
    });

    console.log('Parkings after distance calculation:', parkingsWithDistance);

    // Sort parkings by distance
    parkingsWithDistance.sort((a, b) => a.distance - b.distance);

    // Limit the result to a certain number of nearest parks (e.g., 10)
    const nearestParkings = parkingsWithDistance.slice(0, 4);

    console.log('Nearest parkings:', nearestParkings);

    res.status(200).json(nearestParkings);
  } catch (error) {
    console.error('Error in /parking/getParkinsNearby:', error);
    res.status(500).json({ error: error.message });
  }
};
exports.getParkingPlaces = async (req, res) => {
  try {
    const parkingId = req.params.parkingId;
    const parking = await Parking.findById(parkingId);
    if (!parking) {
      return res.status(404).json({ error: 'Parking not found' });
    }

    const places = parking.floors.flatMap(floor => floor.places);
    res.status(200).json(places);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Internal server error' });
  }
};
exports.getParkingFloors = async (req, res) => {
  try {
    const parkingId = req.params.parkingId;
    const parking = await Parking.findById(parkingId);
    if (!parking) {
      return res.status(404).json({ error: 'Parking not found' });
    }

    res.status(200).json({ floors: parking.floors });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Internal server error' });
  }
};
exports.getParkingCount = async (req, res) => {
  try {
    const parkingCount = await Parking.countDocuments();
    res.status(200).json({ parkingCount });
  } catch (error) {
    console.error(error);
    res.status(500).json({ message: 'Internal server error' });
  }
};