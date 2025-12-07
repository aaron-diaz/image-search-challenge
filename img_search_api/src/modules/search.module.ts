import { Module } from '@nestjs/common';
import { WeaviteModule } from './weaviate.module';
import { SearchController } from 'src/controllers/search.controller';
import { SearchService } from 'src/services/search.service';

@Module({
  imports: [WeaviteModule],
  controllers: [SearchController],
  providers: [SearchService],
})
export class SearchModule {}
