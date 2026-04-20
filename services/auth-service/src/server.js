const http = require('http');
const PORT = 3001;

const server = http.createServer((req, res) => {
  res.end('HabitForge auth-service running');
});

server.listen(PORT, () => {
  console.log(`auth-service listening on port ${PORT}`);
});
