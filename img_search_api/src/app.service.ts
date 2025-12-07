import { Injectable } from '@nestjs/common';
import { WeaviateService } from './services/weaviate.service';

@Injectable()
export class AppService {
  constructor(private readonly weaviateService: WeaviateService) {}
  async getHello(): Promise<string> {
    return 'Hello World!';
  }
}
