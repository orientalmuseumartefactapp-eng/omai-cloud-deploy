import { Controller, UseGuards, UseInterceptors } from '@nestjs/common';
import { FileInterceptor } from '@nestjs/platform-express';
import { Post, UploadedFile } from '@nestjs/common';
import { ImageService } from './image.service';
import { ThrottlerGuard } from '@nestjs/throttler';

@Controller('image')
@UseGuards(ThrottlerGuard)
export class ImageController {
    constructor(private readonly imageService: ImageService) { }

    @Post('identify')
    @UseInterceptors(FileInterceptor('image'))
    async uploadFile(@UploadedFile() file: Express.Multer.File) {
        const response = await this.imageService.identifyImage(file);
        return response.data;
    }
}
