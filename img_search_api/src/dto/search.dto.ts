import { IsOptional, IsString, ValidateIf } from 'class-validator';

export class SearchReqDto {
  @IsOptional()
  @IsString()
  @ValidateIf((o) => !o.file)
  textQuery?: string;

  @ValidateIf((o) => !o.textQuery)
  file?: Express.Multer.File;
}
