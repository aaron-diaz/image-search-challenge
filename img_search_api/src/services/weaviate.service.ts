import { Injectable, OnModuleInit } from '@nestjs/common';
import upsert_img_collection from 'libs/img-collection';
import weaviate, { Collection, WeaviateClient } from 'weaviate-client';

@Injectable()
export class WeaviateService implements OnModuleInit {
  private client: WeaviateClient;
  private collection: Collection;

  async onModuleInit() {
    this.client = await weaviate.connectToLocal();
    this.collection = await upsert_img_collection(
      this.client,
      './images_folder/train/',
      '.JPEG',
      'Image_collection',
    );
  }

  get_client(): WeaviateClient {
    return this.client;
  }

  get_collection(): Collection {
    return this.collection;
  }
}
