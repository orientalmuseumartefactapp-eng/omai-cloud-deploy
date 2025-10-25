import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import mainConfig from './config/main.config';

@Module({
  imports: [
    ConfigModule.forRoot({ load: [mainConfig], envFilePath: '.dev.env' }),
  ],
  controllers: [],
  providers: [],
})
export class AppModule {}
