import { Module } from '@nestjs/common';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { WeaviteModule } from './modules/weaviate.module';
import { SearchModule } from './modules/search.module';

@Module({
  imports: [WeaviteModule, SearchModule],
  controllers: [AppController],
  providers: [AppService],
})
export class AppModule {}
