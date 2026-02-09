import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { ImageModule } from './image/image.module';
import mainConfig from './config/main.config';

@Module({
  imports: [
    ConfigModule.forRoot({ load: [mainConfig], envFilePath: '.dev.env' }),
    ImageModule,
  ],
  controllers: [],
  providers: [],
})
export class AppModule {}
