const express = require("express");
const cors = require("cors");

const authRoutes = require("./routes/auth.routes");
const pedidosRoutes = require("./routes/pedidos.routes");
const productosRoutes = require("./routes/productos.routes");

const app = express();

app.use(cors());
app.use(express.json());

app.use("/api/auth", authRoutes);
app.use("/api/pedidos", pedidosRoutes);
app.use("/api/productos", productosRoutes);

app.get("/", (req, res) => {
  res.json({
    mensaje: "API Aleph Consulting funcionando correctamente 🚀"
  });
});

const PORT = 3000;
app.listen(PORT, () => {
  console.log(`Servidor corriendo en http://localhost:${PORT}`);
});
