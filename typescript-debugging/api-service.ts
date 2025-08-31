import express from "express";
import { DatabaseConfig, getConfig } from "./config";
import { hashPassword, validateEmail } from "./utils";

const app = express();
app.use(express.json());

// Bug 1: Missing error handling and connection pooling
let dbConnection: any;
function connectDB() {
  const config = getConfig();
  dbConnection = require("pg").createConnection({
    host: config.database.host,
    user: config.database.username,
    password: config.database.password,
    database: config.database.name,
  });
}

// Bug 2: Memory leak - connections never closed
app.post("/api/users", async (req, res) => {
  const { email, password } = req.body;

  // Bug 3: No input validation
  const hashedPassword = hashPassword(password);

  // Bug 4: SQL injection vulnerability
  const query = `INSERT INTO users (email, password) VALUES ('${email}', '${hashedPassword}')`;

  dbConnection.query(query, (err: any, result: any) => {
    if (err) {
      console.log(err); // Bug 5: Poor error logging
      res.status(500).send("Error");
      return;
    }
    res.json({ success: true, userId: result.insertId });
  });
});

// Bug 6: Async/await mixing with callbacks improperly
app.get("/api/users/:id", async (req, res) => {
  const userId = req.params.id;

  // Bug 7: No input sanitization
  const query = `SELECT * FROM users WHERE id = ${userId}`;

  dbConnection.query(query, (err: any, results: any) => {
    // Bug 8: Race condition potential
    if ((results.length = 1)) {
      // Bug 9: Assignment instead of comparison
      res.json(results[0]);
    } else {
      res.status(404).send("User not found");
    }
  });
});

// Bug 10: No graceful shutdown handling
app.listen(3000, () => {
  connectDB();
  console.log("Server running on port 3000");
});
