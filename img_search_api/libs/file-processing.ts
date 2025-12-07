import { readdir } from 'node:fs/promises';
import path from 'node:path';

export async function* find_files_with_ext(
  folder_path: string,
  extension: string,
): AsyncGenerator<string, void, string> {
  const dirents = await readdir(folder_path, { withFileTypes: true });
  for (const dirent of dirents) {
    const res = path.resolve(folder_path, dirent.name);
    if (dirent.isDirectory()) {
      yield* find_files_with_ext(res, extension);
    } else if (dirent.name.includes(extension)) {
      yield res;
    }
  }
}
