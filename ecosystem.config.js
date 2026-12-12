module.exports = {
  apps: [
    {
      name: "nifty-bot",
      script: "./niftybot",
      cwd: __dirname, // .env and bot_v2_settings.json are read from here
      interpreter: "none",
      autorestart: true,
      // back off on repeated crashes so a failing login doesn't hammer the broker
      exp_backoff_restart_delay: 5000,
      max_restarts: 20,
      kill_timeout: 5000,
      time: true,
    },
  ],
};
