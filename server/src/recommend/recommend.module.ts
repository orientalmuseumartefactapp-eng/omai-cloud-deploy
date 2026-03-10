import { Module } from '@nestjs/common';
import { RecommendService } from './recommend.service';
import { RecommendController } from './recommend.controller';
import { HttpModule } from '@nestjs/axios';
import { ConfigModule } from '@nestjs/config';

@Module({
  providers: [RecommendService],
  controllers: [RecommendController],
  imports: [HttpModule.registerAsync({ useFactory: () => ({ timeout: 60000, maxRedirects: 5 }) }), ConfigModule]
})
export class RecommendModule { }
