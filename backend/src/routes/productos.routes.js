const express = require("express");

const router = express.Router();

const productos = [
  { id: 1, nombre: "Laptop", precio: 12000 },
  { id: 2, nombre: "Mouse", precio: 350 },
  { id: 3, nombre: "Teclado", precio: 800 }
];

router.get("/", (req, res) => {
  res.json(productos);
});

module.exports = router;
