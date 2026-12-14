# Upstream references and attribution

The two repositories requested for this project are pinned as Git submodules:

| Local path | Upstream | Pinned revision | Purpose |
|---|---|---|---|
| `upstream/ai-perfume-recommender` | https://github.com/youssef0dev/ai-perfume-recommender | `33b7e148a489523bb931b03db766a74fd776ec0d` | Flutter reference for perfume recommendation flows |
| `upstream/haze` | https://github.com/0xEmmo/haze | `e4ba138e3e69b6b6af5ba251dceef54b66497a51` | Fragrance discovery UX reference: scent quiz, family wheel, note pyramid, dry-down and comparison |

## Retrieve both repositories

After cloning PARFUMM, run:

```bash
git submodule update --init --recursive
```

To see the pinned source revisions:

```bash
git submodule status
```

## License and implementation notes

- **Haze:** the pinned upstream contains an MIT `LICENSE` file. Its source is linked as a submodule. The PARFUMM Flutter screens are separately implemented for Android; Haze's photographs are not included. Haze documents its photographs as Unsplash assets with separate image credits and license conditions.
- **AI Perfume Recommender:** no root `LICENSE` file was present at the pinned revision. Its README mentions MIT, but without an actual license file the repository's reuse terms are not sufficiently clear. It is linked as a reference submodule only; its source files are not copied into the PARFUMM app.
- The upstream AI project's face/personality inference is intentionally not reproduced. PARFUMM asks users about scent preferences directly and calculates recommendations locally.
- PARFUMM's demo catalogue, Dart implementation, UI and tests in the root repository are original project files. The demo perfumes are fictional.

Before redistributing or selling any material from an upstream submodule, review that repository's current license and all separate asset/data terms.
