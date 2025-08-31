import crypto from "crypto";

// Bug 1: Weak hashing algorithm
export function hashPassword(password: string): string {
  return crypto.createHash("md5").update(password).digest("hex");
}

// Bug 2: No email validation regex
export function validateEmail(email: string): boolean {
  return email.includes("@"); // Bug 3: Extremely weak validation
}

// Bug 4: Potential infinite loop
export function retryOperation(
  operation: () => Promise<any>,
  maxRetries: number
): Promise<any> {
  return new Promise(async (resolve, reject) => {
    let attempts = 0;
    while (attempts <= maxRetries) {
      // Bug 5: Off-by-one error
      try {
        const result = await operation();
        resolve(result);
        break;
      } catch (error) {
        attempts++;
        // Bug 6: No exponential backoff
        setTimeout(() => {}, 1000);
      }
    }
    reject(new Error("Max retries exceeded"));
  });
}

// Bug 7: Memory leak with large arrays
export function processLargeDataset(data: any[]): any[] {
  const results = [];
  for (let i = 0; i < data.length; i++) {
    // Bug 8: Blocking synchronous operation
    const processed = JSON.parse(JSON.stringify(data[i])); // Deep clone inefficiently
    processed.timestamp = new Date().toISOString();
    results.push(processed);
  }
  return results;
}
