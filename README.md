# IBM Bob Shell in Docker Sandboxes

A community kit for running [IBM Bob Shell](https://bob.ibm.com/docs/shell/tutorials/introduction), IBM's AI coding agent for the terminal, inside [Docker Sandboxes](https://docs.docker.com/sandboxes/). Bob runs in a separate local environment with access to your project directory.

The kit installs Bob Shell 2.1.0. Installation and startup were tested with a dummy key. Key substitution and inference have yet to be verified with a real IBM key.

## Before you start

- Install Docker Sandboxes locally, sign in and start it. You need an `sbx` CLI with Git kit support and `sbx secret set-custom`. The installation was tested with an `sbx` v0.56.0 development build on Apple silicon.
- Set `BOB_API_KEY` in your host shell to an IBM Bob API key with **Inference** scope. See [IBM's setup documentation](https://bob.ibm.com/docs/shell/getting-started/install-and-setup) for API key instructions.

The project directory is bind-mounted into the sandbox. Edits Bob makes there also change your host files.

## Start Bob on your project

Run these commands in your host terminal, from the project directory you want Bob to work on.

1. Create a sandbox named `bob` using this kit. The final `.` shares your current directory.

   ```sh
   sbx create --name bob git+https://github.com/shelajev/ibm-bob-sbx-kit.git .
   ```

2. Register your API key with the host proxy. The value goes through standard input.

   ```sh
   printf '%s' "$BOB_API_KEY" | sbx secret set-custom --sandbox bob --host api.us-east.bob.ibm.com --header Authorization --placeholder sbx-ibm-bob-placeholder --value-stdin
   ```

   The guest's `BOB_API_KEY` is already set to `sbx-ibm-bob-placeholder`. The host proxy substitutes the real key only for the `Authorization` header on requests to `api.us-east.bob.ibm.com`. Any process in the guest can use that credential at this endpoint, so only run code you trust with that access.

3. Launch Bob Shell.

   ```sh
   sbx run --name bob
   ```

   Handle Bob's license, trust, and permission prompts yourself. These commands add no automatic trust or permission flags.

## Optional: check the installed CLI

You can check the installation immediately after step 1, before you configure your key or start Bob.

```sh
sbx exec bob bob --version
```

The expected version is `2.1.0`. To read the help for Bob Shell's non-interactive `run` command inside the sandbox:

```sh
sbx exec bob bob run --help
```

The version check confirms the CLI installation only. It does not test API key substitution or inference.

## Remove the sandbox

When you are finished, run this in your host terminal:

```sh
sbx rm bob
```

Removal discards data stored only inside the guest. Changes already made in the bind-mounted project directory remain on your host.
