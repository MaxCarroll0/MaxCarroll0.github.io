<post-metadata>
  <post-title>Bidirectional Type Slicing: Links and Future Developments</post-title>
  <post-date>2026-11-27</post-date>
  <post-tags>Type Slicing, Hazel, Bidirectional Types, Type Error Debugging, Programming Languages</post-tags>
</post-metadata>

**[Try the latest version of type slicing in your browser](https://hazel.org/build/slicing-calculus-structural/)**: it runs directly in the browser, with no build or installation.

Type slicing answers *why* an expression has the type it has: select a term, query part of its type, and get back the smallest well-formed partial program that still produces it. It works for well-typed and ill-typed code, so it explains both types and type errors. This is a short landing page for [Bidirectional Type Slicing](/papers/bidirectional-type-slicing-popl-preprint) (POPL 2027, with Anil Madhavapeddy and Cyrus Omar) and the work that follows it.

## Links

- **Latest interactive version**: [Hazel with type slicing](https://hazel.org/build/slicing-calculus-structural/), running in the browser ([source branch](https://github.com/hazelgrove/hazel/tree/slicing-calculus-structural)). This link always points to the current development version.
- **Paper**: published paper available at DOI [10.1145/3871750](https://doi.org/10.1145/3871750); also a [page on this site](/papers/bidirectional-type-slicing-popl-preprint) and the preprint [on arXiv](https://arxiv.org/abs/2607.12197).
- **POPL artefact**: the [mechanisation and a static build of Hazel](https://github.com/MaxCarroll0/Bidirectional-Type-Slicing-POPL/releases/tag/POPL2027-artifact) as published with the paper. The Hazel build in the artefact is a static snapshot from the time of publication.

## Future developments

The interactive version above moves ahead of the paper as Hazel's type slicing is extended. Developments will be announced on this page, which will stay at this address.
