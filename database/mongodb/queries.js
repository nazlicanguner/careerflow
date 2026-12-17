// Query 1: Activity log aggregation
// Groups activity logs by entity type and action.

use("careerflow_logs");

db.activity_logs.aggregate([
    {
        $group: {
            _id: {
                entityType: "$entityType",
                action: "$action"
            },
            count: { $sum: 1 }
        }
    },
    {
        $sort: { count: -1 }
    }
]);


// Query 2: MongoDB CRUD operations
// Tests create, read, update and delete using a temporary document.
// This is a database-level test, not the normal append-only log behaviour.

const logs = db.getSiblingDB("careerflow_logs").activity_logs;
const testId = new ObjectId();

// CREATE
logs.insertOne({
    _id: testId,
    entityType: "COMPANY",
    entityId: -999999,
    action: "CREATED",
    message: "Temporary M605 CRUD test",
    occurredAt: new Date()
});

// READ
logs.findOne({ _id: testId });

// UPDATE
logs.updateOne(
    { _id: testId },
    { $set: { action: "UPDATED", message: "M605 CRUD test updated" } }
);

logs.findOne({ _id: testId });

// DELETE
logs.deleteOne({ _id: testId });

// VERIFY
logs.countDocuments({ _id: testId });