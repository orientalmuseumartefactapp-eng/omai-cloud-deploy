import { ApiProperty } from '@nestjs/swagger';
import { IsNotEmpty, IsNumber, IsNumberString } from 'class-validator';

export class ImageIdentificationDto {
    @ApiProperty()
    @IsNumberString()
    @IsNotEmpty()
    readonly priref: string;

    @ApiProperty()
    @IsNumber()
    @IsNotEmpty()
    readonly confidence: number;
}

