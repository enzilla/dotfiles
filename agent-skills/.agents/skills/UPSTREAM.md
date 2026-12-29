# Shared skills

These folders are copied into `.agents/skills/` so GNU Stow can expose the same versions to coding agents. No upstream installer or skill script was run while preparing this package.

| Local skill | Upstream | Pinned revision | License note |
| --- | --- | --- | --- |
| `impeccable` | [pbakaus/impeccable](https://github.com/pbakaus/impeccable/tree/main/.agents/skills/impeccable) | `0fb9d01efd70c5dc0bc341f3baaa297444261f9a` | Apache-2.0 license included |
| `ui-ux-pro-max` | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | `4f2dbb67e64969a9a30ab00742f2d55d66ddec2b` | MIT license included; full skill data/scripts copied |
| `web-design-guidelines` | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills/tree/main/skills/web-design-guidelines) | `1a2c79d4e6c4a2283dc2c614b6538cbe1ed5ca62` | Repository README declares MIT, but no full LICENSE file was present; skill fetches current guidelines from Vercel when used |
| `design-taste-frontend` | [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill/tree/main/skills/taste-skill) | `f6b76575f949707b4e3c37cd86cb44b0b98643e8` | MIT license included; Claude Stop hook removed from frontmatter |
| `animate` | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/main/skills/animate) | `715c1807e08c497cfd1dc4feb450a2a3300ef2a9` | MIT license included |
| `review-animations` | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/main/skills/review-animations) | `715c1807e08c497cfd1dc4feb450a2a3300ef2a9` | MIT license included |
| `animation-performance` | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/main/skills/animation-performance) | `715c1807e08c497cfd1dc4feb450a2a3300ef2a9` | MIT license included |
| `animate-expo` | [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/main/skills/animate-expo) | `715c1807e08c497cfd1dc4feb450a2a3300ef2a9` | MIT license included |
| `humanizer` | [blader/humanizer](https://github.com/blader/humanizer/tree/897c4c2d4ba6af94e842382c0a1df9fea419e121) | `897c4c2d4ba6af94e842382c0a1df9fea419e121` | License included |
| `systematic-debugging` | [obra/superpowers](https://github.com/obra/superpowers/tree/522986dabe61efd8bee711a6ffe30df679cf6195) | `522986dabe61efd8bee711a6ffe30df679cf6195` | License included |
| `tdd`, `grilling`, `setup-matt-pocock-skills`, `to-spec`, `to-tickets`, `grill-with-docs`, `domain-modeling`, `codebase-design`, `improve-codebase-architecture` | [mattpocock/skills](https://github.com/mattpocock/skills/tree/558baad362af1352fb24c7998d758ba15ed8d581) | `558baad362af1352fb24c7998d758ba15ed8d581` | License included |

Ponytail is the local full-mode snapshot from Codex ([upstream](https://github.com/SuperCodeAgents/ponytail-skill), MIT, original commit unknown). Handoff preserves the local timestamp reminder.

UI UX Pro Max lives in the optional package. Local changes narrow activation descriptions and limit optional lookups. Impeccable defers marketing direction to Taste. Debugging refers to the shared tdd and verification-gate skills. Planning uses sibling files, local fact checks and permission-aware delegation. Optional search examples use the installed skill directory. Preserve these edits when refreshing upstream copies.
