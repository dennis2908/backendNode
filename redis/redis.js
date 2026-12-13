const { createClient } = require("redis");

const redisClient = createClient({
  socket: {
    host: process.env.REDIS_HOST || "127.0.0.1",
    port: Number(process.env.REDIS_PORT || 6379)
  }
});

redisClient.on("error", (err) => console.log(err));
redisClient.connect();

module.exports = redisClient;
