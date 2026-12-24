# Run IBM Bob Shell in Docker Sandboxes

<img align="right" width="144" src="assets/bob.png" alt="">

This community kit includes IBM's terminal coding agent, Bob Shell, for local project work.

Before running it, install and start [Docker Sandboxes](https://docs.docker.com/sandboxes/) using the public [`sbx` releases](https://github.com/docker/sbx-releases/releases), sign in with `sbx login`, and [save your Bob API key once](#save-your-bob-api-key-once). Then run this in your host terminal from your project directory.

```sh
sbx run --name bob docker.io/olegselajev241/ibm-bob-sbx-kit:latest .
```

The final `.` shares your current directory with Bob. Edits there change your host files. The kit opens an interactive Bob Shell session. Review any license, trust and permission prompts yourself.

The kit is available on [Docker Hub](https://hub.docker.com/r/olegselajev241/ibm-bob-sbx-kit) with tags `1.0.0` and `latest`. Kit 1.0.0 installs Bob Shell 2.1.0.

## Save your Bob API key once

In your host shell, set `BOB_API_KEY` to an [IBM Bob API key with Inference scope](https://bob.ibm.com/docs/shell/getting-started/install-and-setup). Save it as a global custom secret before launching Bob.

```sh
printf '%s' "${BOB_API_KEY:?Set BOB_API_KEY first}" | sbx secret set-custom \
  --env BOB_API_KEY --host api.us-east.bob.ibm.com \
  --header Authorization --placeholder sbx-ibm-bob-placeholder --value-stdin
```

`api.us-east.bob.ibm.com` is Bob Shell's default API gateway. Inside the sandbox, `BOB_API_KEY` contains a placeholder. The command configures the host proxy to substitute your real key in the `Authorization` header for requests to that gateway. Real-key substitution and paid inference have not been verified with this kit.

This secret is global. Any process in any local sandbox can use your key at that gateway. Only run code you trust with that access. Once saved, [launch Bob on your project](#run-ibm-bob-shell-in-docker-sandboxes).

## Check Bob Shell and reopen the sandbox

While Bob is open, run the version check from another host terminal.

```sh
sbx exec bob bob --version
```

Expect Bob Shell `2.1.0`. For non-interactive command help, run `sbx exec bob bob run --help`.

To return to the same sandbox later, run `sbx run --name bob`.

## Remove the sandbox or saved key

Run `sbx rm bob` in your host terminal to delete the sandbox and its private files. Your project edits and the global secret remain.

To remove the saved key from Docker Sandboxes for all local sandboxes, run

```sh
sbx secret rm --placeholder sbx-ibm-bob-placeholder
```
