import { Module } from '@nestjs/common';
import { ImageController } from './image.controller';
import { ImageService } from './image.service';
import { HttpModule } from '@nestjs/axios';
import { ConfigModule } from '@nestjs/config';

@Module({
    providers: [ImageService],
    controllers: [ImageController],
    imports: [HttpModule.registerAsync({ useFactory: () => ({ timeout: 60000, maxRedirects: 5 }) }), ConfigModule],
    exports: []
})
export class ImageModule { }
