# Apple Cat Hub

A black-and-white Blox Fruits companion project.

## Repository structure

```
Apple-Cat-Hub/
├── loader.lua
├── sea1.lua
├── sea2.lua
├── sea3.lua
├── assets/
│   └── apple-cat.webp
└── README.md
```

## Sea detection

The planned loader identifies the current experience Sea using its PlaceId and routes to the matching module:

- First Sea → `sea1.lua`
- Second Sea → `sea2.lua`
- Third Sea → `sea3.lua`

Place IDs must be verified before implementation. Unknown IDs should produce a clear unsupported-place message.

## Feature planning

Each Sea module has its own feature groups and behavior specifications. Features must document what they do, their dependencies, and known limitations. Unreliable client-only visual features are excluded from the supported feature list.

## Scope

This repository is for UI, read-only companion information, and legitimate systems for experiences the project owner controls. It does not include executor-based cheats or gameplay automation that provides an unfair advantage in public game servers.

## Branding

The supplied Apple Cat image is intended to be stored at `assets/apple-cat.webp`. The previously considered Roblox asset ID is not used.
