import path from "node:path";
import { createServer } from "node:http";
import dotenv from "dotenv";
import express from "express";
import next from "next";
import { configureExpressApp } from "./server/expressApp.js";

if (process.argv.includes("--production")) {
  process.env.NODE_ENV = "production";
}

const rootDir = process.cwd();
dotenv.config({ path: path.join(rootDir, ".env.local"), quiet: true });
dotenv.config({ path: path.join(rootDir, ".env"), quiet: true });

const dev = process.env.NODE_ENV !== "production";
const port = Number.parseInt(process.env.PORT || "3000", 10);

const nextApp = next({ dev, dir: rootDir });
const handleNextRequest = nextApp.getRequestHandler();

nextApp
  .prepare()
  .then(() => {
    const expressApp = configureExpressApp(express());

    // Hand all non-API / non-upload requests to Next.js 16 App Router
    expressApp.use((req, res) => handleNextRequest(req, res));

    const httpServer = createServer(expressApp);

    httpServer.listen(port, () => {
      console.log(
        `> We The Car Buyers unified server listening on http://localhost:${port} (${
          dev ? "development" : "production"
        } • Node ${process.version})`
      );
    });
  })
  .catch((err) => {
    console.error("Failed to start unified Next.js + Express server:", err);
    process.exit(1);
  });

