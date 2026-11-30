# Design

Where things are in this repo and how they work together.
What belongs here is in [VISION.md](VISION.md).

## Requirements

1. **One job per document.** Everything in a document serves its job.
2. **Name and describe the role, not the current entries.** A file name, title, index line or opening stays true when entries are added.
   No file is named after one entry.
3. **One subject per folder.** A harness folder holds that harness's pages, instructions, config and scripts.
   A tool folder does the same for its tool.
4. **`index.md` only points.** One line per file, saying its role.
5. **Config copies are named like the real file.** They sit in a `config/` folder.
   A partial copy says it holds only the keys the machine setup writes.
6. **Same kind, same shape.** Every tool, framework and platform folder follows one shape.
7. **The pattern is the guide.** A new file copies the shape of its siblings and the shapes in [templates/dotfiles.md](templates/dotfiles.md).
   No recipe list exists.
   When no shape fits, the change is a design change: update the template first.
8. **One vocabulary.** Every term is defined once, in the glossary, before a page uses it.
9. **Each page stands alone.** A page links only to files in this repository and to public sources.

## Layout

This repo follows [templates/dotfiles.md](templates/dotfiles.md) > 'Layout', and each folder has the shape that template gives.
It adds these entries:

- **Tools:** the folders [tools/index.md](tools/index.md) lists.
- **Frameworks:** the folders [frameworks/index.md](frameworks/index.md) lists.
- **Platforms:** the folders [platforms/index.md](platforms/index.md) lists.

Each later folder, such as `harnesses/`, gets its shape in the template before its first file.
