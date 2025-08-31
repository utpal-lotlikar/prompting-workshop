export interface DatabaseConfig {
  host: string;
  username: string;
  password: string;
  name: string;
  port: number;
}

export interface AppConfig {
  port: number;
  database: DatabaseConfig;
  jwtSecret: string;
  logLevel: string;
}

// Bug 1: No environment validation
export function getConfig(): AppConfig {
  return {
    port: parseInt(process.env.PORT), // Bug 2: No fallback, could be NaN
    database: {
      host: process.env.DB_HOST, // Bug 3: Could be undefined
      username: process.env.DB_USER,
      password: process.env.DB_PASS,
      name: process.env.DB_NAME,
      port: parseInt(process.env.DB_PORT), // Bug 4: No validation
    },
    jwtSecret: process.env.JWT_SECRET, // Bug 5: No fallback for critical security
    logLevel: process.env.LOG_LEVEL || "info",
  };
}

// Bug 6: Synchronous file reading can block event loop
export function loadConfigFromFile(filePath: string): AppConfig {
  const fs = require("fs");
  const configData = fs.readFileSync(filePath, "utf8");
  return JSON.parse(configData); // Bug 7: No error handling for invalid JSON
}
