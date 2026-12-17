# Vendored design and motion skills

These folders are copied into `.agents/skills/` so GNU Stow can expose the same versions to coding agents. No upstream installer or skill script was run while preparing this package.

| Local skill | Upstream | Pinned revision | License note |
| --- | --- | --- | --- |
| `frontend-design` | [anthropics/skills](https://github.com/anthropics/skills/tree/main/skills/frontend-design) | `2c5958ecac7cee2b583967a2c4981d0f4a75c579` | Apache-2.0 terms included as `LICENSE.txt` |
| `impeccable` | [pbakaus/impeccable](https://github.com/pbakaus/impeccable/tree/main/.agents/skills/impeccable) | `0fb9d01efd70c5dc0bc341f3baaa297444261f9a` | Apache-2.0 license included |
| `ui-ux-pro-max` | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | `4f2dbb67e64969a9a30ab00742f2d55d66ddec2b` | MIT license included; full skill data/scripts copied |
| `web-design-guidelines` | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills/tree/main/skills/web-design-guidelines) | `1a2c79d4e6c4a2283dc2c614b6538cbe1ed5ca62` | Repository README declares MIT, but no full LICENSE file was present; skill fetches current guidelines from Vercel when used |
| `design-taste-frontend` | [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill/tree/main/skills/taste-skill) | `f6b76575f949707b4e3c37cd86cb44b0b98643e8` | MIT license included; full assets/scripts copied, including the upstream Stop hook |
| `animate` | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/main/skills/animate) | `715c1807e08c497cfd1dc4feb450a2a3300ef2a9` | MIT license included |
| `review-animations` | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/main/skills/review-animations) | `715c1807e08c497cfd1dc4feb450a2a3300ef2a9` | MIT license included |
| `animation-performance` | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/main/skills/animation-performance) | `715c1807e08c497cfd1dc4feb450a2a3300ef2a9` | MIT license included |
| `animate-expo` | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/main/skills/animate-expo) | `715c1807e08c497cfd1dc4feb450a2a3300ef2a9` | MIT license included |

Local precedence rule: when Taste skill and Impeccable give conflicting visual direction, follow `design-taste-frontend`. Impeccable remains available for compatible commands such as critique, audit, and polish.
