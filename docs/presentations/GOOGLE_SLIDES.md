# Opening and publishing the deck

`markdown-the-new-programing-language.pptx` is the editable deck: 19 slides, 16:9, with speaker notes. `markdown-the-new-programing-language.pdf` is the same deck for Speaker Deck. Both come from `slides.md` through `make slides`.

## Google Slides

1. Get the file from a clone, or open [it on GitHub](https://github.com/wallaceespindola/markdown-the-new-programing-language/blob/main/docs/presentations/markdown-the-new-programing-language.pptx) and click **Download raw file**.
2. In [Google Slides](https://slides.google.com), open a blank presentation, then **File > Open > Upload** and drop the file in.
3. Use **File > Save as Google Slides** to edit a native copy.

To add the slides to a deck you already have, use **File > Import slides** and leave **Keep original theme** checked.

## Keynote and PowerPoint

Open the PPTX with **File > Open**. It uses Arial and Courier New only, so the layout stays the same.

## Speaker Deck

Speaker Deck takes PDF only. Upload `markdown-the-new-programing-language.pdf` with these fields:

- **Title:** Markdown Is the New Programming Language
- **Category:** Technology
- **Language:** English
- **Visibility:** Public

**Description:**

```text
Coding agents act on Markdown files much like a machine acts on source code: change one line in a rules file or a spec, and the software that comes out is different. What's missing is the compiler. An agent doesn't reject a vague spec, it guesses.

This talk takes the comparison seriously and shows where it breaks. It walks through the files, a one-page spec for an invoice export and a loop that puts tests and review where the compiler would be.

What the talk covers:
- Why a chat with an agent is a spec written in the wrong order
- The Markdown files that change what gets built, compared with modules, imports, scope and functions
- A short rules file and a one-page spec
- The missing compiler, and why the same spec can give different code
- Clarifying questions as the nearest thing to a compile error
- A five-step loop and four prompts that stay the same for every feature
- When to write one page, one PRD or a whole folder
- Recording what you rejected, so the agent stops proposing it
- Where specs don't pay off, and how to try one on your next ticket

Code and examples:
https://github.com/wallaceespindola/markdown-the-new-programing-language

Related articles:
- Dev.to: Markdown: The New Programming Language? Exploring Spec-Driven Development in the AI Era
  https://dev.to/wallaceespindola/markdown-the-new-programming-language-exploring-spec-driven-development-in-the-ai-era-2na2
- Medium: Markdown Is Becoming the Language of Software Engineering in the AI Era
  https://medium.com/@wallaceespindola/markdown-is-becoming-the-language-of-software-engineering-in-the-ai-era-f727dbce788c
- LinkedIn: Markdown: The New Programming Language
  https://www.linkedin.com/pulse/markdown-new-programming-language-wallace-espindola-0fi8e/
- Substack: Markdown Is Becoming the Language We Use to Build Software
  https://wallaceespindola.substack.com/p/markdown-is-becoming-the-language
- Hashnode: Is Markdown becoming a programming language? Spec-driven development with AI
  https://wallaceespindola.hashnode.dev/is-markdown-becoming-a-programming-language-spec-driven-development-with-ai
- AI Lounge: Markdown is the new programming language, minus the compiler
  https://ai.lounge.ai/p/markdown-is-the-new-programming-language-minus-the-compiler-dec-28-2026

Speaker: Wallace Espindola, Solution Architect
Email: wallace.espindola@gmail.com
LinkedIn: https://www.linkedin.com/in/wallaceespindola/
GitHub: https://github.com/wallaceespindola/
More talks (Sessionize): https://sessionize.com/wallace-espindola/
All links: https://linktr.ee/wallace.espindola
Support my work: https://www.buymeacoffee.com/wallace.espindola
```

## Diagrams

The sources are the `.svg` files in `diagrams/`. `make diagrams` renders them to PNG.
