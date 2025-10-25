import { DocumentBuilder } from '@nestjs/swagger';

export const swaggerConfig = new DocumentBuilder()
  .setTitle('Oriental Museum Mobile App API')
  .setDescription('Oriental Museum Mobile App API')
  .setVersion('0.0.1')
  .addTag('test')
  .build();
