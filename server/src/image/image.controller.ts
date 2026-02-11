import { Controller, UseGuards, UseInterceptors } from '@nestjs/common';
import { FileInterceptor } from '@nestjs/platform-express';
import { Post, UploadedFile } from '@nestjs/common';
import { ImageService } from './image.service';
import { ThrottlerGuard } from '@nestjs/throttler';
import { ApiBody, ApiConsumes, ApiOperation, ApiTags } from '@nestjs/swagger';

@Controller('image')
@ApiTags('Image Recognition')
@UseGuards(ThrottlerGuard)
export class ImageController {
    constructor(private readonly imageService: ImageService) { }

    @Post('identify')
    @UseInterceptors(FileInterceptor('image'))
    @ApiOperation({ summary: 'Identify artefacts in an uploaded image' })
    @ApiConsumes('multipart/form-data')
    @ApiBody({
        description: 'Image file payload',
        schema: {
            type: 'object',
            properties: {
                image: { type: 'string', format: 'binary' }
            },
            required: ['image']
        }
    })
    async uploadFile(@UploadedFile() file: Express.Multer.File) {
        const response = await this.imageService.identifyImage(file);
        return response.data;
    }
}
