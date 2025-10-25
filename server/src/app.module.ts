import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import mainConfig from './config/main.config';

@Module({
  imports: [ConfigModule.forRoot({ load: [mainConfig] })],
  controllers: [],
  providers: [],
})
export class AppModule {}
