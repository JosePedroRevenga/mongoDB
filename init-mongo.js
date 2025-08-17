db = db.getSiblingDB('transportHubDB');

db.createUser({
  user: process.env.MONGO_INITDB_ROOT_USERNAME || "admin",
  pwd: process.env.MONGO_INITDB_ROOT_PASSWORD || "admin",
  roles: [{ role: "readWrite", db: "admin" }]
});

db.createUser({
  user: process.env.MONGO_INITDB_TRANSPORTHUB_USERNAME || "transporthub",
  pwd: process.env.MONGO_INITDB_TRANSPORTHUB_PASSWORD || "transporthub",
  roles: [{ role: "readWrite", db: "transportHubDB" }]
});