# Prompts for working from a spec

Four short prompts, one per step. The spec carries the content, so the prompts stay the same for every feature.

## 1. Find the gaps

```text
Read spec.md. List what is ambiguous or missing, the most expensive to get wrong first.
Don't write code and don't answer the questions yourself.
```

Answer in `spec.md`, under `## Clarifications`.

## 2. Write the tests

```text
Read spec.md. Write one failing test per acceptance criterion and name the criterion in the test.
Don't write the implementation yet.
```

Review these tests yourself. They do the job a compiler does for source code.

## 3. Implement

```text
Implement spec.md until the tests pass. Don't change the tests.
If the spec doesn't answer something, stop and ask.
```

## 4. Check the result against the spec

```text
Compare the diff with spec.md. List every behaviour in the diff that the spec doesn't ask for,
and every rule in the spec that the diff doesn't cover.
```

When something is wrong because the spec was unclear, fix the spec first and then the code. Commit both in the same pull request.
