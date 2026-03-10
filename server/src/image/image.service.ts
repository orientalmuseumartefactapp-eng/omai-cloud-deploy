import { HttpService } from '@nestjs/axios';
import { Injectable } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { catchError, firstValueFrom } from 'rxjs';
import { AxiosResponse } from 'axios';
import FormData from 'form-data';
import { mapAxiosErrorToHttpException } from '../common/http/http-external-error.util';
import { ImageIdentificationDto } from './dto/image.dto';

@Injectable()
export class ImageService {
    constructor(private readonly httpService: HttpService, private readonly configService: ConfigService) { }

    async identifyImage(file: Express.Multer.File): Promise<AxiosResponse<ImageIdentificationDto[]>> {
        let IMAGE_API_ROOT = this.configService.get<string>('ir_api', 'http://localhost:5001');

        // Ensure the URL has a protocol (http:// or https://)
        if (!IMAGE_API_ROOT.startsWith('http://') && !IMAGE_API_ROOT.startsWith('https://')) {
            IMAGE_API_ROOT = `http://${IMAGE_API_ROOT}`;
        }

        // Build multipart/form-data body expected by the image recognition API
        const formData = new FormData();
        formData.append('image', file.buffer, {
            filename: file.originalname ?? 'upload.jpg',
            contentType: file.mimetype ?? 'application/octet-stream',
        });

        // Use URL object to safely combine base and path
        const apiUrl = new URL('/api/image/identify', IMAGE_API_ROOT).href;
        
        const IMAGE_API_KEY = this.configService.get<string>('ir_api_key', 'default-dev-key');

        return await firstValueFrom(
            this.httpService
                .post<ImageIdentificationDto[]>(apiUrl, formData, {
                    headers: {
                        ...formData.getHeaders(),
                        'X-API-KEY': IMAGE_API_KEY,
                    },
                })
                .pipe(
                    catchError((error: any) => {
                        mapAxiosErrorToHttpException(error, 'image recognition service');
                    }),
                ),
        );
    }
}
