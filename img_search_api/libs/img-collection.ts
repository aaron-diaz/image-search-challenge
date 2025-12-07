import weaviate, { Collection, WeaviateClient } from 'weaviate-client';
import { find_files_with_ext } from './file-processing';
import { readFileSync } from 'node:fs';

async function train_img_collection(
  collection: Collection,
  folder: string,
  extension: string,
) {
  const batchSize = 10;
  let dataObject = [];

  let counter = 0;

  for await (const file of find_files_with_ext(folder, extension)) {
    const file_name = file.split('/').slice(-2).join('/');
    console.log(`Adding ${file_name}`);

    const item = {
      title: file_name,
      poster: readFileSync(file, { encoding: 'base64' }),
    };

    dataObject.push(item);
    ++counter;

    if (counter % batchSize == 0) {
      await collection.data.insertMany(dataObject);
      dataObject = [];
    }
  }

  if (counter % batchSize !== 0) {
    await collection.data.insertMany(dataObject);
  }
}

export default async function upsert_img_collection(
  client: WeaviateClient,
  folder: string,
  extension: string,
  name: string,
): Promise<Collection> {
  if (await client.collections.exists(name)) {
    return client.collections.get(name);
  }
  const collection = await client.collections.create({
    name: name,
    properties: [
      {
        name: 'title',
        dataType: 'text' as const,
      },
      {
        name: 'poster',
        dataType: 'blob' as const,
      },
    ],
    vectorizers: [
      weaviate.configure.vectors.multi2VecClip({
        name: 'title_vector',
        imageFields: [
          {
            name: 'poster',
            weight: 0.9,
          },
        ],
        textFields: [
          {
            name: 'title',
            weight: 0.1,
          },
        ],
      }),
    ],
  });
  train_img_collection(collection, folder, extension);
}
