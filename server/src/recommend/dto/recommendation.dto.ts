import { ApiProperty } from "@nestjs/swagger";
import { IsNotEmpty, IsNumber, isNumberString, IsNumberString, IsPositive } from "class-validator";

export class RecommendationDto {
    @ApiProperty()
    @IsNotEmpty()
    @IsNumber()
    @IsNumberString()
    readonly priref: string;

    @ApiProperty()
    @IsNotEmpty()
    @IsNumber()
    readonly similarity: number;
}

export class RecommendationRequestDto {
    @ApiProperty()
    @IsNumberString()
    readonly priref: string;

    @ApiProperty()
    @IsPositive()
    readonly k: number;
}