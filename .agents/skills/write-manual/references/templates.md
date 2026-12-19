# Diátaxis page templates

Copy the template that matches the reader's goal and replace bracketed placeholders. Keep sections tight; remove optional blocks you do not need.

## Tutorial (`manual/tutorials/<slug>.mdx`)

```mdx
---
title: [Verb phrase: Build your first X]
description: [One sentence stating what the reader will finish and learn.]
---

import { Steps } from "@astrojs/starlight/components";

[One or two sentences: what you will build and roughly how long it takes.]

## Before you start

- [Prerequisite 1 with a link, e.g., [Install Control Center](/manual/install/)]
- [Prerequisite 2]

<Steps>

1. **[Action title]**

   [Short, concrete instruction using exact **UI labels**.]

2. **[Action title]**

   [Show the exact result the reader should see so they know it worked.]

3. **[Action title]**

   [Complete the workflow.]

</Steps>

## Recap

- [Thing the reader did or created]
- [Key mental model takeaway in one line]

**Next:** [Title of next tutorial or guide](/manual/tutorials/<next>/)
```

## How-to guide (`manual/guides/<slug>.mdx`)

```mdx
---
title: [Task-oriented title]
description: [One sentence naming who/what this helps you do.]
---

import { Steps, Tabs, TabItem } from "@astrojs/starlight/components";

[One or two sentences: what this feature does in plain English and when to use it.]

## [Main task]

<Steps>

1. Open **Settings → [Section] → [Page]**.
2. [Do the thing.]
3. [Verify the result.]

</Steps>

## [Common variant or platform split]

<Tabs>
  <TabItem label="[Option A]">
    [Steps or snippet for Option A.]
  </TabItem>
  <TabItem label="[Option B]">
    [Steps or snippet for Option B.]
  </TabItem>
</Tabs>

<details>
<summary>Advanced options and edge cases</summary>

[Rare settings, caveats, or migration notes kept out of the main path.]

</details>

## Troubleshooting

- **[Symptom]:** [Cause and concrete fix.]

## Related guides

- [Sibling guide](/manual/guides/<slug>/)

## Related concepts

- [Concept explaining how it works](/manual/concepts/<slug>/)
```

## Concept (`manual/concepts/<slug>.mdx`)

```mdx
---
title: [Topic name]
description: [One sentence explaining the core idea covered.]
---

[One short paragraph introducing the mental model in everyday language. Contrast with a familiar analogy only if it genuinely clarifies.]

## How [it] works

[Explain the lifecycle, data flow, or ownership boundary in 2–4 short paragraphs or a crisp bullet list.]

## Key tradeoffs and rules

- **[Rule or guarantee]:** [What holds and why it matters to a developer, PM, or admin.]
- **[Boundary or limit]:** [What it intentionally does not do.]

## Related guides

- [Guide using this concept](/manual/guides/<slug>/)

## Related concepts

- [Related concept](/manual/concepts/<slug>/)
```

## Reference (`manual/reference/<slug>.mdx`)

```mdx
---
title: [Lookup domain]
description: [One sentence naming the exact facts documented here.]
---

[One sentence stating scope and source of truth, e.g., defaults and CLI version notes.]

## [Group 1]

| Name | Default | Description |
| --- | --- | --- |
| `--flag` | `value` | [Concise factual behavior.] |

## [Group 2]

| Key | Allowed values | Notes |
| --- | --- | --- |
| `SETTING_NAME` | `a` \| `b` | [Constraint or side effect.] |

## See also

- [Related guide](/manual/guides/<slug>/)
- [Related concept](/manual/concepts/<slug>/)
```
