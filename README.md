# Game engine techniques — code examples

A collection of minimal code examples showing the **core** of common game engine techniques. The goal is to understand *how* things work, without full engine setup or boilerplate.

Currently **244 techniques** across 18 categories (rendering, physics, AI, networking, etc.).

## Structure

Each language or framework has its own folder with one file per technique:

```
play/
├── README.md
├── cpp/          # Generic C++
├── rust/         # Generic Rust
├── gdscript/     # Godot
├── bevy/         # Bevy (Rust ECS)
├── raylib/       # raylib (C)
├── love/         # LÖVE (Lua)
├── unreal/       # Unreal Engine
├── unity/        # Unity
├── hlsl/         # DirectX shaders
├── wgsl/         # WebGPU shaders
├── metal/        # Apple Metal shaders
├── cryengine/    # CryEngine
└── ...
```

Filenames use the same `snake_case` pattern across folders, based on the technique name.

## Languages and frameworks

| Language / framework | Folder | Status | Documentation |
|---|---|---|---|
| C++ | [cpp/](cpp/) | ✅ 244 snippets | [cpp/README.md](cpp/README.md) |
| Rust | [rust/](rust/) | ✅ 244 snippets | [rust/README.md](rust/README.md) |
| C# | [csharp/](csharp/) | ✅ 244 snippets | [csharp/README.md](csharp/README.md) |
| Python | [python/](python/) | ✅ 244 snippets | [python/README.md](python/README.md) |
| GLSL | [glsl/](glsl/) | ✅ 244 snippets | [glsl/README.md](glsl/README.md) |
| Zig | [zig/](zig/) | ✅ 244 snippets | [zig/README.md](zig/README.md) |
| Godot GDScript | [gdscript/](gdscript/) | ✅ 244 snippets | [gdscript/README.md](gdscript/README.md) |
| Bevy | [bevy/](bevy/) | ✅ 244 snippets | [bevy/README.md](bevy/README.md) |
| raylib | [raylib/](raylib/) | ✅ 244 snippets | [raylib/README.md](raylib/README.md) |
| LÖVE | [love/](love/) | ✅ 244 snippets | [love/README.md](love/README.md) |
| Unreal Engine | [unreal/](unreal/) | ✅ 244 snippets | [unreal/README.md](unreal/README.md) |
| Unity | [unity/](unity/) | ✅ 244 snippets | [unity/README.md](unity/README.md) |
| HLSL | [hlsl/](hlsl/) | ✅ 244 snippets | [hlsl/README.md](hlsl/README.md) |
| WGSL | [wgsl/](wgsl/) | ✅ 244 snippets | [wgsl/README.md](wgsl/README.md) |
| Metal | [metal/](metal/) | ✅ 244 snippets | [metal/README.md](metal/README.md) |
| Lua | [lua/](lua/) | ✅ 244 snippets | [lua/README.md](lua/README.md) |
| Haxe | [haxe/](haxe/) | ✅ 244 snippets | [haxe/README.md](haxe/README.md) |
| Odin | [odin/](odin/) | ✅ 244 snippets | [odin/README.md](odin/README.md) |
| CryEngine | [cryengine/](cryengine/) | ✅ 244 snippets | [cryengine/README.md](cryengine/README.md) |

## What's in each snippet?

- **20–60 lines** — only the essentials
- **One-line comment** at the top explaining the technique
- **Markers** (`// <--`, `# <--`, `-- <--`) where the interesting logic happens
- **Pseudo-code** — shows the pattern, not a complete project

## Getting started

1. Pick a language or framework from the table above
2. Open the README in that folder for links to all files
3. Open a snippet file and look for the marker comments

| Framework | Start here |
|---|---|
| Godot | [gdscript/README.md](gdscript/README.md) |
| Bevy | [bevy/README.md](bevy/README.md) |
| Unity | [unity/README.md](unity/README.md) |
| Unreal | [unreal/README.md](unreal/README.md) |
| raylib | [raylib/README.md](raylib/README.md) |
| LÖVE | [love/README.md](love/README.md) |
| CryEngine | [cryengine/README.md](cryengine/README.md) |

## Contributing

Add a new folder with one file per technique and a `README.md` with links. Filenames should match across folders, e.g. `cpp/deferred_rendering.cpp` and `rust/deferred_rendering.rs`.
