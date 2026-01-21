/*
Doing "node app.js" directly will log
---
NODE_ENV: undefined
APP_NAME: undefined
APP_PORT: undefined
App is running...
App is running...
---
*/

console.log("NODE_ENV:", process.env.NODE_ENV);
console.log("APP_NAME:", process.env.APP_NAME);
console.log("APP_PORT:", process.env.APP_PORT);

// After every 5 seconds, the log will appear in terminal
setInterval(() => {
  console.log("App is running...");
}, 5000);
