# IBM Bob Shell in Docker Sandboxes

## Run Bob in your project

Install [Docker Sandboxes](https://docs.docker.com/sandboxes/), sign in and [set up your Bob API key once](#set-up-your-bob-api-key-once). Then run this community kit from your project directory.

```sh
sbx run --name bob docker.io/olegselajev241/ibm-bob-sbx-kit:latest .
```

The final `.` shares your current directory with Bob, so edits there change your host files. To reopen the same sandbox, run `sbx run --name bob`.

The kit launches an interactive Bob Shell session. Review any license, trust and permission prompts yourself. Startup was tested with a dummy key. Key substitution and inference remain unverified with a real IBM key.

## Set up your Bob API key once

Sign in with `sbx login` if needed. Set `BOB_API_KEY` in your host shell to an [IBM Bob Inference API key](https://bob.ibm.com/docs/shell/getting-started/install-and-setup), then store it as a global custom secret.

```sh
printf '%s' "${BOB_API_KEY:?Set BOB_API_KEY first}" | sbx secret set-custom \
  --env BOB_API_KEY --host api.us-east.bob.ibm.com \
  --header Authorization --placeholder sbx-ibm-bob-placeholder --value-stdin
```

`api.us-east.bob.ibm.com` is Bob Shell's default API gateway. **Any local sandbox can use your key at that host.** Inside the sandbox, `BOB_API_KEY` holds a placeholder. The host proxy replaces it with your key in the `Authorization` header for that gateway.

Now [run Bob](#run-bob-in-your-project).

## Check the installation

```sh
sbx exec bob bob --version
```

Expect Bob Shell 2.1.0.

For help with non-interactive tasks, run `sbx exec bob bob run --help`.

## Remove the sandbox or the key

`sbx rm bob` deletes the sandbox and its private files. Your project edits and the global secret remain.

To remove the key from Docker Sandboxes for all projects, run

```sh
sbx secret rm --placeholder sbx-ibm-bob-placeholder
```
