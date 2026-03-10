import { Body, Controller, Post, UsePipes, ValidationPipe } from '@nestjs/common';
import { RecommendService } from './recommend.service';
import { ApiBody, ApiConsumes, ApiOkResponse, ApiOperation, ApiExtraModels, getSchemaPath } from '@nestjs/swagger';
import { RecommendationDto, RecommendationRequestDto } from './dto/recommendation.dto';

@ApiExtraModels(RecommendationDto, RecommendationRequestDto)
@Controller('recommend')
export class RecommendController {
    constructor(private readonly recommendationService: RecommendService) { }

    @Post()
    @ApiOperation({ summary: 'Get recommendations of other artefacts to view depending on a given artefact' })
    @ApiConsumes('application/json')
    @ApiBody({
        description: 'Artefact priref and number of similar items to return',
        type: RecommendationRequestDto,
        examples: {
            sample: {
                summary: 'Request example',
                value: {
                    priref: '11508',
                    k: 5,
                },
            },
        },
    })
    @ApiOkResponse({
        description: 'List of similar artefacts with similarity scores',
        content: {
            'application/json': {
                schema: {
                    type: 'array',
                    items: { $ref: getSchemaPath(RecommendationDto) },
                },
                example: [
                    { "priref": '11519', "similarity": 0.785614013671875 },
                    { "priref": '11773', "similarity": 0.7454088926315308 },
                    { "priref": '11574', "similarity": 0.7108352780342102 },
                    { "priref": '13793', "similarity": 0.7018544673919678 },
                    { "priref": '11294', "similarity": 0.6949697136878967 },
                ],
            },
        },
    })
    @UsePipes(new ValidationPipe())
    async getRecommendtation(@Body() reqBody: RecommendationRequestDto) {
        const response = await this.recommendationService.recommend(reqBody);
        return response;
    }
}
