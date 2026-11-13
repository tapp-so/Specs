# tapp-so/Specs

CocoaPods specs repo for the Tapp native iOS SDKs (`Tapp`, `Tapp-Networking`, `Tapp-Adjust`).
CocoaPods trunk becomes read-only on 2 Dec 2026; new Tapp versions are published here.

## Podfile

```ruby
source 'https://github.com/tapp-so/Specs.git'   # must come first
source 'https://cdn.cocoapods.org/'
```

Every version ever published to trunk is mirrored here verbatim (`scripts/backfill.sh`),
because CocoaPods only uses the first source that lists a pod. `Adjust` is not mirrored.

## Publishing (draft, to be validated in the local dry run)

1. Merge the native version and push its approved tag.
2. `pod spec lint <Pod>.podspec --sources=https://github.com/tapp-so/Specs.git,https://cdn.cocoapods.org/`
3. Approved `pod repo push` of the JSON spec to this repo, in order Tapp-Networking, Tapp, Tapp-Adjust.
4. Verify with a clean `pod install --repo-update`.
