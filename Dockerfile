FROM node:24-alpine
RUN apk add --no-cache git
RUN git clone --depth 1 https://github.com/Pruthvi1717/Emma-English-tuitor-.git /app

WORKDIR /app/Backend
RUN npm install

WORKDIR /app/Frontend
RUN rm -rf .next && npm install

ENV DEEPGRAM_API_KEY=""
ENV GROQ_API_KEY=""
ENV SARVAM_API_KEY=""
ENV PORT="3000"



WORKDIR /app
EXPOSE 3000 3001
CMD ["sh", "-c", "(cd Backend && npm run dev) & cd Frontend && npm run dev"]


#commands to run 
# first download and install docker on your system then run this below commands with your API keys and it is easily available on their 
# respective website


# docker build -t emma-tutor .
# docker run --rm -p 3000:3000 -p 3001:3001 -e DEEPGRAM_API_KEY=your_deepgram_key -e GROQ_API_KEY=your_groq_key -e SARVAM_API_KEY=your_sarvam_key emma-tutor
# run https://localhost:3001 in any browser