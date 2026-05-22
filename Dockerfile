# 1. 베이스 이미지 - Node.js 환경에서 시작
FROM node:20-alpine

# 2. 컨테이너 안에서 작업할 폴더
WORKDIR /app

# 3. 의존성 정보 먼저 복사 (캐싱 최적화)
COPY package*.json ./

# 4. 라이브러리 설치
RUN npm install

# 5. 나머지 소스 코드 복사
COPY . .

# 6. 컨테이너가 사용할 포트 알려주기
EXPOSE 3000

# 7. 컨테이너 시작될 때 실행할 명령어
CMD ["node", "index.js"]