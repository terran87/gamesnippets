# Game engine teknikker — kodeeksempler

En samling minimale kodeeksempler som viser **kjernen** i vanlige spillmotor-teknikker. Målet er å forstå *hvordan* ting fungerer, uten full engine-setup eller boilerplate.

Teknikkene er listet opp i [list.md](list.md) — for tiden **244 stk.** fordelt på 18 kategorier (rendering, fysikk, AI, nettverk, osv.).

## Struktur

Hvert språk eller rammeverk har sin egen mappe med én fil per teknikk:

```
play/
├── list.md
├── README.md
├── cpp/          # Generisk C++
├── rust/         # Generisk Rust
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

Filnavn følger samme mønster på tvers av mapper: `snake_case` basert på teknikknavnet.

## Språk og rammeverk

| Språk / rammeverk | Mappe | Status | Dokumentasjon |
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

## Hva er i hver snippet?

- **20–60 linjer** — bare det essensielle
- **Én linje kommentar** øverst som forklarer teknikken
- **Markører** (`// <--`, `# <--`, `-- <--`) der den interessante logikken skjer
- **Pseudo-kode** — viser mønsteret, ikke et komplett prosjekt

## Kom i gang

1. Se oversikten i [list.md](list.md)
2. Velg språk/rammeverk i tabellen over
3. Åpne README-en i mappen for lenker til alle filer

| Rammeverk | Start her |
|---|---|
| Godot | [gdscript/README.md](gdscript/README.md) |
| Bevy | [bevy/README.md](bevy/README.md) |
| Unity | [unity/README.md](unity/README.md) |
| Unreal | [unreal/README.md](unreal/README.md) |
| raylib | [raylib/README.md](raylib/README.md) |
| LÖVE | [love/README.md](love/README.md) |
| CryEngine | [cryengine/README.md](cryengine/README.md) |

## Bidra / utvide

Nye språk legges til som egen mappe med én fil per teknikk i `list.md` og en `README.md` med lenker.
