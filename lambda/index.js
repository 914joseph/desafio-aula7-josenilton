// lambda/index.js
// Node.js 20 — usa módulo CommonJS (exports) para compatibilidade máxima

exports.handler = async (event) => {
  console.log("Evento recebido:", JSON.stringify(event, null, 2));

  // event.body contém o corpo da requisição POST (string JSON)
  let body = {};
  try {
    body = JSON.parse(event.body || "{}");
  } catch (e) {
    body = { raw: event.body };
  }

  return {
    statusCode: 200,
    headers: {
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      message: "Lambda funcionando! Desafio Aula 07",
      received: body,
      timestamp: new Date().toISOString(),
    }),
  };
};