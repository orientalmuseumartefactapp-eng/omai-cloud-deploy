import { Controller, FileTypeValidator, ParseFilePipe, UseGuards, UseInterceptors } from '@nestjs/common';
import { FileInterceptor } from '@nestjs/platform-express';
import { Post, UploadedFile } from '@nestjs/common';
import { ImageService } from './image.service';
import { ThrottlerGuard } from '@nestjs/throttler';
import { ApiBody, ApiConsumes, ApiExtraModels, ApiOkResponse, ApiOperation, ApiTags, getSchemaPath } from '@nestjs/swagger';
import { ImageIdentificationDto } from './dto/image.dto';

@Controller('image')
@ApiTags('Image Recognition')
@ApiExtraModels(ImageIdentificationDto)
@UseGuards(ThrottlerGuard)
export class ImageController {
    constructor(private readonly imageService: ImageService) { }

    @Post('identify')
    @UseInterceptors(FileInterceptor('image'))
    @ApiOperation({ summary: 'Identify artefacts in an uploaded image' })
    @ApiConsumes('multipart/form-data')
    @ApiBody({
        description: 'Image file payload (jpeg, jpg, png, webp, heic, heif)',
        schema: {
            type: 'object',
            properties: {
                image: { type: 'string', format: 'binary' }
            },
            required: ['image']
        },
    })
    @ApiOkResponse({
        description: 'Recognised artefacts ordered by confidence',
        content: {
            'application/json': {
                schema: {
                    type: 'array',
                    items: { $ref: getSchemaPath(ImageIdentificationDto) },
                },
                example:
                    [
                        {
                            "confidence": 0.71728515625,
                            "priref": "24988"
                        },
                        {
                            "confidence": 0.7109375,
                            "priref": "19574"
                        },
                        {
                            "confidence": 0.70849609375,
                            "priref": "49884"
                        }
                    ],
            },
        },
    })
    async uploadFile(@UploadedFile(new ParseFilePipe({
        validators: [
            new FileTypeValidator({ fileType: /^image\/(jpeg|jpg|png|webp|heic|heif)$/i })
        ]
    })) file: Express.Multer.File): Promise<ImageIdentificationDto[]> {
        const response = await this.imageService.identifyImage(file);
        return response.data;
    }
}
