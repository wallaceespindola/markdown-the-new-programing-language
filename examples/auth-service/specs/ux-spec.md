# UX spec

## Sign in

1. The user opens `https://<tenant>.app.example` and sees one button: **Sign in with your company account**.
2. The button goes to the identity provider. There is no form on our side.
3. After sign-in the user lands on the page they first asked for.

## States

| Situation                                    | What the user sees                                                              |
| -------------------------------------------- | ------------------------------------------------------------------------------- |
| Unknown tenant address                       | "We can't find this workspace. Check the address with your admin."              |
| Sign-in cancelled or refused by the provider | "Sign-in didn't finish. Try again." with the same button                        |
| User has no membership in the tenant         | "Your account isn't part of this workspace. Ask your admin for access."         |
| Refresh fails while working                  | A dialog over the page: "Please sign in again." Unsaved input stays on the page |
| Last admin tries to remove themselves        | "A workspace needs at least one admin. Add another one first."                  |

## Rules

- Error messages say what to do next. They never show codes or provider error text.
- Every action works with a keyboard, and focus moves to the error message when one appears.
