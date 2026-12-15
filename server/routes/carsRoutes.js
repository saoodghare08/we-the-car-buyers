import { Router } from "express";
import { requireAdminAuth } from "../middleware/auth.js";
import {
  getPublicCars,
  getPublicCarBySlug,
  listAdminCars,
  getAdminCarById,
  createCar,
  updateCar,
  updateCarQuickFlags,
  deleteCar,
} from "../../src/lib/repositories/carsRepo.js";

export const publicCarsRouter = Router();
export const adminCarsRouter = Router();

// --- Public Inventory Endpoints (`status != 'sold'`) ---
publicCarsRouter.get("/", async (_req, res) => {
  const cars = await getPublicCars();
  return res.json({ cars });
});

publicCarsRouter.get("/:slug", async (req, res) => {
  const car = await getPublicCarBySlug(req.params.slug);
  if (!car) {
    return res.status(404).json({ error: "Vehicle not found." });
  }
  return res.json({ car });
});

// --- Admin Inventory Management Endpoints (`/api/admin/cars/*`) ---
adminCarsRouter.use(requireAdminAuth);

adminCarsRouter.get("/", async (req, res) => {
  const cars = await listAdminCars({
    search: req.query.search || "",
    status: req.query.status || "all",
    category: req.query.category || "all",
  });
  return res.json({ cars });
});

adminCarsRouter.get("/:id", async (req, res) => {
  const car = await getAdminCarById(req.params.id);
  if (!car) {
    return res.status(404).json({ error: "Vehicle not found." });
  }
  return res.json({ car });
});

adminCarsRouter.post("/", async (req, res) => {
  try {
    const car = await createCar(req.body || {});
    return res.status(201).json({ car });
  } catch (err) {
    return res.status(400).json({ error: err.message });
  }
});

adminCarsRouter.put("/:id", async (req, res) => {
  try {
    const car = await updateCar(req.params.id, req.body || {});
    if (!car) {
      return res.status(404).json({ error: "Vehicle not found." });
    }
    return res.json({ car });
  } catch (err) {
    return res.status(400).json({ error: err.message });
  }
});

adminCarsRouter.patch("/:id/status", async (req, res) => {
  const car = await updateCarQuickFlags(req.params.id, req.body || {});
  if (!car) {
    return res.status(404).json({ error: "Vehicle not found." });
  }
  return res.json({ car });
});

adminCarsRouter.delete("/:id", async (req, res) => {
  const deleted = await deleteCar(req.params.id);
  if (!deleted) {
    return res.status(404).json({ error: "Vehicle not found." });
  }
  return res.json({ ok: true });
});

