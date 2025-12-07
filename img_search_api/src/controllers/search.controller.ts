import {
  Controller,
  Post,
  Body,
  UseInterceptors,
  UploadedFile,
} from '@nestjs/common';
import { SearchService } from 'src/services/search.service';
import { SearchReqDto } from 'src/dto/search.dto';
import { FileInterceptor } from '@nestjs/platform-express';

@Controller('search')
export class SearchController {
  constructor(private readonly searchService: SearchService) {}

  @Post('upload')
  @UseInterceptors(FileInterceptor('file'))
  async searchByUpload(
    @UploadedFile() file: Express.Multer.File,
    @Body() searchReq: SearchReqDto,
  ) {
    return await this.searchService.search({
      file: file,
    });
  }

  @Post()
  async searchByText(@Body() body: { textQuery: string }) {
    return await this.searchService.search({
      textQuery: body.textQuery.trim(),
    });
  }
}
