import { Injectable } from '@nestjs/common';
import { WeaviateService } from './weaviate.service';
import { SearchReqDto } from 'src/dto/search.dto';
import { BaseHybridOptions } from 'weaviate-client';
import { IncludeVector } from 'weaviate-client/dist/node/cjs/collections/types/internal';

@Injectable()
export class SearchService {
  constructor(private readonly weaviateService: WeaviateService) {}

  async search(searchReq: SearchReqDto) {
    try {
      const collection = this.weaviateService.get_collection();
      const { textQuery, file } = searchReq;
      const options: BaseHybridOptions<
        undefined,
        undefined,
        IncludeVector<undefined>
      > = {
        limit: 50,
        returnMetadata: ['distance'],
      };
      if (textQuery) {
        const results = await collection.query.hybrid(textQuery, options);
        return {
          results: results.objects.map(({ properties }) => properties.title),
        };
      }

      if (file) {
        const base64Image = searchReq.file.buffer.toString('base64');
        const results = await collection.query.nearImage(base64Image, options);
        return {
          results: results.objects.map(({ properties }) => properties.title),
        };
      }

      throw new Error('The body must contain either an image or text query');
    } catch (error) {
      console.log(error);
    }
  }
}
