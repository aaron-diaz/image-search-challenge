import { Module } from '@nestjs/common';
import { WeaviateService } from 'src/services/weaviate.service';

@Module({
  providers: [WeaviateService],
  exports: [WeaviateService],
})
export class WeaviteModule {}
