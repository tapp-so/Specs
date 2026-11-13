# tapp-so/Specs

CocoaPods specs repo for the Tapp native iOS SDKs:

- `Tapp`
- `Tapp-Networking`
- `Tapp-Adjust`

CocoaPods trunk becomes read-only on 2 Dec 2026. New Tapp versions are published here instead.

## Using the Tapp pods

Add both sources to your Podfile, with the Specs source first:

```ruby
source 'https://github.com/tapp-so/Specs.git'   # must come first
source 'https://cdn.cocoapods.org/'
```

Both lines are required, in this order. Once a Podfile declares any source, CocoaPods stops adding trunk automatically, so the CDN line is needed for all your other pods.

Every version ever published to trunk is mirrored here verbatim (see `scripts/backfill.sh`). CocoaPods only uses the first source that lists a pod, so this repo must come first and must carry the full version history. The `Adjust` pod is not mirrored and continues to be served from the CDN.

## Publishing

Publishing is manual for now. Any automation needs approval first.

### One-time setup (per machine)

```sh
pod repo add tapp-so https://github.com/tapp-so/Specs.git
```

### Release steps

Start once the native version-bump PR is merged and the approved git tag exists on the native repo.

**Tapp and Tapp-Networking:** run a full lint.

```sh
pod spec lint <Pod>.podspec --allow-warnings --sources=https://github.com/tapp-so/Specs.git,https://cdn.cocoapods.org/
```

**Tapp-Adjust:** full lint fails on newer Xcode because of Adjust. Instead:

1. Run `pod spec lint Tapp-Adjust.podspec --quick`.
2. Run an SPM build.
3. Push with `--no-lint` (below).

**Push:**

```sh
pod repo push tapp-so <Pod>.podspec --allow-warnings --use-json --sources=https://github.com/tapp-so/Specs.git,https://cdn.cocoapods.org/
```

For Tapp-Adjust, add `--no-lint` to the push command.

### Publish order

1. `Tapp-Networking`
2. `Tapp`
3. `Tapp-Adjust`

### Verify

After each push, verify with a clean `pod install --repo-update`.
