const express = require('express');
const app = express();
const PORT = 3000;

app.get('/', (req, res) => {
  res.json({ message: 'Hello, Docker World! 🐳' });
});

app.get('/hello', (req, res) => {
  res.json({ message: '안녕하세요! 첫 Docker 배포 성공!' });
});

app.listen(PORT, () => {
  console.log(`서버가 ${PORT} 포트에서 실행 중입니다`);
});