/**
 * AKTU BCS552 Web Technology Lab - Experiment 08
 * MongoDB Aggregation Framework Queries
 * Database: collegeDB
 * Collection: users
 */

// 1. Switch to collegeDB and drop previous collection
use collegeDB;
db.users.drop();

// 2. Insert sample documents
db.users.insertMany([
    { name: "Aarav Sharma", age: 21, city: "Lucknow" },
    { name: "Ananya Gupta", age: 22, city: "Kanpur" },
    { name: "Rohan Verma", age: 20, city: "Lucknow" },
    { name: "Ishita Singh", age: 23, city: "Noida" },
    { name: "Vikram Malhotra", age: 25, city: "Noida" },
    { name: "Pooja Patel", age: 21, city: "Kanpur" },
    { name: "Siddharth Das", age: 24, city: "Lucknow" },
    { name: "Neha Joshi", age: 22, city: "Varanasi" },
    { name: "Aditya Kumar", age: 20, city: "Noida" },
    { name: "Kavya Tiwari", age: 23, city: "Varanasi" }
]);

print("=== 1. Sample Documents Inserted ===");
printjson(db.users.find().toArray());

print("\n=== 2. Aggregation: $match ===");
// Filter users with age >= 22
printjson(db.users.aggregate([
    { $match: { age: { $gte: 22 } } }
]).toArray());

print("\n=== 3. Aggregation: $group with $avg and $sum ===");
// Group by city, calculate average age and total user count
printjson(db.users.aggregate([
    {
        $group: {
            _id: "$city",
            averageAge: { $avg: "$age" },
            totalUsers: { $sum: 1 }
        }
    }
]).toArray());

print("\n=== 4. Aggregation: $sort, $project, and $limit ===");
// Project formatted fields, sort descending by age, limit to top 3
printjson(db.users.aggregate([
    {
        $project: {
            _id: 0,
            userName: "$name",
            userCity: "$city",
            userAge: "$age"
        }
    },
    { $sort: { userAge: -1 } },
    { $limit: 3 }
]).toArray());

print("\n=== 5. Complete Aggregation Pipeline ===");
// Multi-stage pipeline: match age >= 21, group by city, calculate avg & sum, project readable fields, sort by avg age desc
printjson(db.users.aggregate([
    { $match: { age: { $gte: 21 } } },
    {
        $group: {
            _id: "$city",
            averageAge: { $avg: "$age" },
            userCount: { $sum: 1 }
        }
    },
    {
        $project: {
            city: "$_id",
            _id: 0,
            averageAge: { $round: ["$averageAge", 2] },
            userCount: 1
        }
    },
    { $sort: { averageAge: -1 } }
]).toArray());
