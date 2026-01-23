const express = require("express");
const db = require("../config/firebase");

const router = express.Router();

router.post("/", async (req, res) => {
  try {
    const pedido = req.body;

    pedido.fecha = new Date();
    pedido.estado = "Capturado";

    await db.collection("pedidos").add(pedido);

    res.status(201).json({ mensaje: "Pedido guardado correctamente" });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

router.get("/", async (req, res) => {
  try {
    const snapshot = await db.collection("pedidos").get();
    const pedidos = snapshot.docs.map(doc => ({
      id: doc.id,
      ...doc.data()
    }));

    res.json(pedidos);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

module.exports = router;
