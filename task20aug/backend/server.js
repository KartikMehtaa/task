const express = require("express");
const os = require("os");

const app = express();
const PORT = 3000;

app.get("/server-info", (req, res) => {
    const interfaces = os.networkInterfaces();

    let ip = "Unknown";

    for (const interfaceName of Object.keys(interfaces)) {
        for (const network of interfaces[interfaceName]) {
            if (network.family === "IPv4" && !network.internal) {
                ip = network.address;
                break;
            }
        }
    }

    res.json({
        name: "Kartik",
        dateTime: new Date().toLocaleString("en-IN"),
        hostname: os.hostname(),
        serverIP: ip
    });
});

app.listen(PORT, "0.0.0.0", () => {
    console.log(`Backend running on port ${PORT}`);
});
