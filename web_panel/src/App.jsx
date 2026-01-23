import { useEffect, useState } from "react";
import axios from "axios";

function App() {
  const [pedidos, setPedidos] = useState([]);

  useEffect(() => {
    axios.get("http://localhost:3000/api/pedidos")
      .then(res => setPedidos(res.data));
  }, []);

  return (
    <div style={{ padding: 20 }}>
      <h1>Panel Aleph Consulting</h1>
      <table border="1">
        <thead>
          <tr>
            <th>Producto</th>
            <th>Precio</th>
            <th>Estado</th>
          </tr>
        </thead>
        <tbody>
          {pedidos.map(p => (
            <tr key={p.id}>
              <td>{p.producto}</td>
              <td>${p.precio}</td>
              <td>{p.estado}</td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}

export default App;
