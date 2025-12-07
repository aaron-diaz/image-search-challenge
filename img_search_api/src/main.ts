import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';
import { join } from 'node:path';
import { NestExpressApplication } from '@nestjs/platform-express';

async function bootstrap() {
  const app = await NestFactory.create<NestExpressApplication>(AppModule);

  const path = join(__dirname, '..', '..', 'images_folder', 'train');
  app.useStaticAssets(path, {
    prefix: '/image/',
  });
  console.log(path);

  await app.listen(process.env.PORT ?? 3000);
}
bootstrap();
