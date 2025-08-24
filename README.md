# Reproduce lfstack crash

On my M1 MacBook Pro:

```bash
podman machine init --now
while podman build -t test .; do :; done
```

## Notes

- On my machine the crash does not reproduce deterministically, so the loop gives it multiple tries
- Looping just the `node` command in the Dockerfile does not seem to work
- The reproducability varied on my machine over time, I have no idea why
- It seems like even the namings of the files affect the likelihood of reproducing the crash (might be wrong, humans tend to see a pattern when there is none)
