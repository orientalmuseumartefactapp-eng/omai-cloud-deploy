FROM node:20-slim

# 1. Setup pnpm
ENV CI=true
ENV PNPM_HOME="/pnpm"
ENV PATH="$PNPM_HOME:$PATH"
RUN corepack enable

WORKDIR /app

# 2. Install dependencies 
COPY package.json pnpm-lock.yaml ./
RUN --mount=type=cache,id=pnpm,target=/pnpm/store pnpm install --frozen-lockfile

# 3. Copy the source code INTO the image
COPY . .

# 4. Expose the NestJS port - you do process.env.PORT ?? 3000 so I just assumed 3000
EXPOSE 3000 

# 5. Run start:dev 
CMD ["pnpm", "run", "start:dev"]
