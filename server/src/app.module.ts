import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { ImageModule } from './image/image.module';
import mainConfig from './config/main.config';
import { ThrottlerModule } from '@nestjs/throttler';
import { RecommendModule } from './recommend/recommend.module';

@Module({
  imports: [
    ConfigModule.forRoot({ isGlobal: true, load: [mainConfig], envFilePath: '.dev.env' }),
    ImageModule,
    ThrottlerModule.forRoot({
      throttlers: [
        {
          // Allow only 10 requests per 10 seconds
          ttl: 10000,
          limit: 10,
        }
      ]
    }),
    RecommendModule,
  ],
  controllers: [],
  providers: [],
})
export class AppModule { }
