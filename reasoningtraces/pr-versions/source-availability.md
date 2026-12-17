# Public PR source availability

This audit uses the public LemmaLib tree at `433705084919ac05205fc59930bcc699b32e128d`. It measures the contents of the version graph and two public storage indexes. [Version graph](https://github.com/ilakkmanoharan/lemmalib/blob/433705084919ac05205fc59930bcc699b32e128d/reasoningtraces/pr-versions/version-graph.json) · [Left to Solve source manifest](https://github.com/ilakkmanoharan/lemmalib/blob/433705084919ac05205fc59930bcc699b32e128d/left-to-solve/manifest.json) · [Older patch packets](https://github.com/ilakkmanoharan/lemmalib/blob/433705084919ac05205fc59930bcc699b32e128d/research/pr-versions/graph.json).

| Evidence | Count at the audited commit |
| --- | ---: |
| Public PRs in the version graph | 165 |
| Revision nodes with a URL containing the exact commit SHA | 243 |
| Distinct commit URLs across the revision nodes | 239 |
| Stored source-file copies whose bytes match the manifest’s origin and archive SHA-256 | 213 |
| Stored source-file copies associated with exact nodes in this graph | 209 |
| Graph nodes with at least one such stored file copy | 109 |
| Separate graph nodes with a pinned, stored historical patch packet | 5 |
| Graph nodes with a stored file or patch in the two audited indexes | 114 |

GitHub Codespaces checked the 213 archive files against both SHA-256 values in the pinned manifest and confirmed the presence of all five separately indexed patch packets. Four of the 213 files belong to [owner-fork PR #13](https://github.com/ilakkmanoharan/open-math-agents/pull/13), which the audited version graph omitted. The accompanying [source manifest for PR #13](sources/ilakkmanoharan/open-math-agents/13/manifest.json) associates those existing bytes and the already stored catalogue dependency with the exact proof commit. It also identifies the retained unified diff.

The audit establishes stored evidence for at least 114 graph nodes. The two surveyed indexes establish no comparable stored-file or patch coverage for the other 129 nodes. LemmaLib contains other source paths whose exact revision associations are outside this audit. A stored file or patch covers its declared paths and may still depend on a separately pinned base tree, toolchain or catalogue.

GitHub’s standard commit endpoint returned a server-load error for two revisited owner-fork commits. The public low-level endpoint returned both commit objects and both exact trees. Each targeted source directory matched the three expected blob IDs and GitHub returned all six file blobs. Among these targeted checks, zero historical objects or files remained unavailable. This audit checks all graph URL shapes and the two flagged commits through their Git objects. [RUP additions revision](https://github.com/ilakkmanoharan/open-math-agents/commit/d58a9b9914549f4456b4b589d5932c4bd99c2918) · [Hilbert octant boundary revision](https://github.com/ilakkmanoharan/open-math-agents/commit/2ff17ccdc66f2557859faa27ddd4fbf95cf34d2b).

For broader durable coverage, use the existing public source URLs as candidates. Select mathematical source files changed at the exact revision and any proof receipt or dependency pin the record actually uses. Verify public repository visibility, the originating commit and each selected blob independently from the source repository. Reuse a byte-identical LemmaLib copy when one exists. Add the remaining selected files alongside their public origin and checksum, with separate coverage labels for full proof packets, partial changed sources and diffs. Preserve unavailable paths as explicit gaps. [Machine-readable audit](source-availability.json).
