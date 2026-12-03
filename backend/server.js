
const express = require("express");
const cors = require("cors");
const dotenv = require("dotenv");
const path = require("path");

// Cargar variables privadas
dotenv.config({ path: path.join(__dirname, ".env") });

const app = express();
const PORT = Number(process.env.PORT) || 3000;

// Permitir conexiones locales desde Flutter Web
app.use(cors({
  origin: /^http:\/\/(localhost|127\.0\.0\.1)(:\d+)?$/
}));

// Comprobar el funcionamiento del servidor
app.get("/api/health", (req, res) => {
  res.json({
    mensaje: "Backend de Cat Explorer funcionando correctamente"
  });
});

// Obtener gatos desde TheCatAPI
app.get("/api/cats", async (req, res) => {
  const apiKey = process.env.THECATAPI_KEY;

  if (!apiKey) {
    return res.status(503).json({
      error: "La clave API no está configurada"
    });
  }

  try {
    const url =
      "https://api.thecatapi.com/v1/images/search" +
      "?limit=20&has_breeds=1&include_breeds=1";

    const respuesta = await fetch(url, {
      headers: {
        "x-api-key": apiKey
      },
      signal: AbortSignal.timeout(15000)
    });

    if (!respuesta.ok) {
      console.error("Error de TheCatAPI:", respuesta.status);
      return res.status(502).json({
        error: "No se pudo consultar TheCatAPI"
      });
    }

    const gatos = await respuesta.json();

    if (!Array.isArray(gatos)) {
      return res.status(502).json({
        error: "Respuesta inesperada de TheCatAPI"
      });
    }

    res.json(gatos);

  } catch (error) {
    console.error("Error al consultar TheCatAPI:", error.message);

    res.status(502).json({
      error: "Error de conexión con TheCatAPI"
    });
  }
});

// Iniciar el servidor
app.listen(PORT, "127.0.0.1", () => {
  console.log(`Servidor activo en http://localhost:${PORT}`);
});
