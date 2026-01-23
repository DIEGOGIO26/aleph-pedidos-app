const express = require("express");
const jwt = require("jsonwebtoken");

const router = express.Router();

const USERS = [
  { id: 1, email: "vendedor@aleph.com", password: "123456", role: "vendedor" },
  { id: 2, email: "admin@aleph.com", password: "123456", role: "admin" }
];

router.post("/login", (req, res) => {
  const { email, password } = req.body;

  const user = USERS.find(
    u => u.email === email && u.password === password
  );

  if (!user) {
    return res.status(401).json({ mensaje: "Credenciales incorrectas" });
  }

  const token = jwt.sign(
    { id: user.id, role: user.role },
    "aleph_secret_key",
    { expiresIn: "8h" }
  );

  res.json({ token, role: user.role });
});

module.exports = router;
