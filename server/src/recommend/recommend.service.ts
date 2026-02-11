import { HttpService } from '@nestjs/axios';
import { Injectable } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { catchError, firstValueFrom, map } from 'rxjs';
import { RecommendationDto, RecommendationRequestDto } from './dto/recommendation.dto';
import { mapAxiosErrorToHttpException } from 'src/common/http/http-external-error.util';

@Injectable()
export class RecommendService {
    constructor(private readonly httpService: HttpService, private readonly configService: ConfigService) { }

    async recommend(recomReq: RecommendationRequestDto) {
        const RECOMMENDER_API_BASE = this.configService.get<string>('recom_api', 'http://localhost:5000')

        return await firstValueFrom(
            this.httpService.get<RecommendationDto[]>(RECOMMENDER_API_BASE.concat('/api/recommender/recommend'), { data: recomReq }).pipe(
                map((res) => res.data),
                catchError((e: any) => {
                    throw mapAxiosErrorToHttpException(e, 'recommendation service')
                }),
            )
        );
    }
}
