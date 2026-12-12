---
inclusion: always
name: git-auth-safety
description: Require explicit approval before changing Git authentication or transport.
---

# Git authentication safety

When a Git operation fails because the configured authentication method is unavailable or rejected, stop and report the failure.

Do not bypass the failure by changing the remote URL, transport, protocol, account, credential helper, SSH identity, or authentication method. Do not use GitHub CLI tokens, HTTPS credentials, askpass helpers, another stored account, or any other alternate credential unless the user explicitly approves that exact method after the failure.

Authorization to push, fetch, clone, or otherwise contact a remote does not authorize switching away from the repository's configured authentication method. Ask first even when the alternate method would be temporary and would not modify persistent configuration.

Do not unlock, replace, decrypt, or reconfigure SSH keys or agents without explicit approval. Never request, expose, print, log, store, or interpolate a passphrase or token.

After an authentication failure, the safe default is to leave all local commits and files intact, explain what failed, and give the user the command they can run themselves. Resume only after the user chooses how authentication should proceed.
