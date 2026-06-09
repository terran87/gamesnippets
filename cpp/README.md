# Game engine snippets (C++)

Minimal, selvforklarende kodeeksempler som demonstrerer kjernen i vanlige spillmotor-teknikker. Hver fil er 20–60 linjer pseudo-C++ uten full engine-setup.

Basert på [list.md](../list.md) — **244 teknikker** fordelt på **18 kategorier**.

## Slik bruker du dem

- Åpne en `.cpp`-fil for å se kjernelogikken til én teknikk
- Se etter `// <--` i koden — det markerer det viktigste
- Filene er **ikke** ment å kompileres direkte; de viser mønsteret du ville implementert i en ekte motor
- Filnavn er `snake_case` og matcher teknikknavnet (f.eks. «Deferred rendering» → `deferred_rendering.cpp`)

## Kategorioversikt

| Kategori | Hva det dekker |
|---|---|
| **Rendering** | Alt som havner på skjermen — sprites, meshes, lys, post-processing |
| **Anti-aliasing og visuelle effekter** | Glatter kanter og legger til filmiske effekter (bloom, DOF, tåke) |
| **Belysning og skygger** | Lyskilder, materialer, skygger og global illumination |
| **Culling og synlighet** | Hopper over det kameraet ikke ser — sparer GPU-tid |
| **Mesh og geometri** | Hvordan 3D-former bygges, forenkles og sendes til GPU |
| **Animasjon** | Bevegelse via keyframes, skjelett, blending og IK |
| **Kollisjon og fysikk** | Trefftesting, simulering og karakterbevegelse |
| **Kamera og input** | Spilløkke, tid, kamera og peking i verden |
| **AI og gameplay** | Fiende-logikk, pathfinding og dynamisk vanskelighetsgrad |
| **Verden og streaming** | Store verdener delt i chunks, lastet og organisert |
| **Prosedural generering** | Tilfeldig, men kontrollert innhold via noise og regler |
| **Engine-arkitektur** | ECS, minne, jobber og hvordan systemer henger sammen |
| **UI og editor** | Menyer, HUD og verktøy for å bygge spill i editoren |
| **Lyd** | 2D/3D-lyd, attenuation, mixer og musikk |
| **Nettverk** | Flerspiller — prediksjon, interpolasjon og replikering |
| **Matte og transformasjoner** | Vektorer, matriser og geometri brukt overalt i motoren |
| **Debugging og profiling** | Verktøy for å finne feil og måle ytelse |
| **Saving og dataformat** | Lagre og laste spilltilstand |

## Innhold

- [Rendering](#rendering) (25)
- [Anti-aliasing og visuelle effekter](#anti-aliasing-og-visuelle-effekter) (11)
- [Belysning og skygger](#belysning-og-skygger) (16)
- [Culling og synlighet](#culling-og-synlighet) (14)
- [Mesh og geometri](#mesh-og-geometri) (17)
- [Animasjon](#animasjon) (13)
- [Kollisjon og fysikk](#kollisjon-og-fysikk) (19)
- [Kamera og input](#kamera-og-input) (16)
- [AI og gameplay](#ai-og-gameplay) (14)
- [Verden og streaming](#verden-og-streaming) (11)
- [Prosedural generering](#prosedural-generering) (12)
- [Engine-arkitektur](#engine-arkitektur) (17)
- [UI og editor](#ui-og-editor) (11)
- [Lyd](#lyd) (9)
- [Nettverk](#nettverk) (11)
- [Matte og transformasjoner](#matte-og-transformasjoner) (11)
- [Debugging og profiling](#debugging-og-profiling) (10)
- [Saving og dataformat](#saving-og-dataformat) (7)

---

## Rendering

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [Sprite rendering](sprite_rendering.cpp) | 2D | Tegne 2D-bilder, figurer, UI, tiles, effekter |
| [Tilemap rendering](tilemap_rendering.cpp) | 2D | Rutenettverden med tiles (Terraria, Zelda, Stardew) |
| [Pixel art rendering](pixel_art_rendering.cpp) | 2D | Bevarer skarpe piksler uten blur |
| [Isometric rendering](isometric_rendering.cpp) | 2D/3D | Skrå kameravinkel — city builders, Diablo |
| [Mesh rendering](mesh_rendering.cpp) | 3D | Tegne 3D-modeller laget av vertices og triangles |
| [Forward rendering](forward_rendering.cpp) | 3D | Hvert objekt tegnes med lys direkte |
| [Deferred rendering](deferred_rendering.cpp) | 3D | Lagre i G-buffer, beregn lys etterpå |
| [Hybrid rendering](hybrid_rendering.cpp) | 3D | Blanding av forward og deferred |
| [PBR](pbr.cpp) | 3D | Realistiske materialer med roughness, metallic, albedo, normal maps |
| [Toon / cel shading](toon_cel_shading.cpp) | 2D/3D | Tegneserieaktig grafikk |
| [Low-poly shading](low_poly_shading.cpp) | 3D | Stil der flater og enkle former er tydelige |
| [Billboarding](billboarding.cpp) | 3D | 2D-sprite som alltid vender mot kamera |
| [Skybox / skydome](skybox_skydome.cpp) | 3D | Himmel rundt verden |
| [Terrain rendering](terrain_rendering.cpp) | 3D | Tegne landskap, fjell, bakker, daler |
| [Water rendering](water_rendering.cpp) | 2D/3D | Vann med refleksjon, bølger, transparens |
| [Particle rendering](particle_rendering.cpp) | 2D/3D | Røyk, ild, støv, gnister, magi |
| [Batch rendering](batch_rendering.cpp) | 2D/3D | Samle mange draw calls til færre for bedre ytelse |
| [Instancing](instancing.cpp) | 2D/3D | Tegne mange like objekter med én draw call |
| [Render-to-texture](render_to_texture.cpp) | 2D/3D | Tegne til texture i stedet for direkte til skjermen |
| [Post-processing](post_processing.cpp) | 2D/3D | Bloom, blur, vignette, fargejustering etter rendering |
| [HDR rendering](hdr_rendering.cpp) | 3D | Lysstyrke over 0–1, gir bedre bloom og lys |
| [Tone mapping](tone_mapping.cpp) | 3D | Konverterer HDR til vanlig skjermbilde |
| [Gamma correction](gamma_correction.cpp) | 2D/3D | Riktig lys- og fargevisning |
| [Text rendering](text_rendering.cpp) | 2D/3D | Tegne tekst, menyer, debug-info |
| [UI rendering](ui_rendering.cpp) | 2D | Knapper, menyer, HUD, inventory |

## Anti-aliasing og visuelle effekter

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [MSAA](msaa.cpp) | 3D | Klassisk anti-aliasing på geometri |
| [FXAA](fxaa.cpp) | 2D/3D | Rask skjermbasert anti-aliasing |
| [TAA](taa.cpp) | 3D | Temporal anti-aliasing — bruker tidligere frames |
| [Motion blur](motion_blur.cpp) | 3D | Bevegelsesuskarphet |
| [Depth of field](depth_of_field.cpp) | 3D | Kamera-fokus, bakgrunn blurry |
| [Bloom](bloom.cpp) | 2D/3D | Sterke lys gløder |
| [Ambient occlusion / SSAO](ambient_occlusion_ssao.cpp) | 3D | Mørkere kontaktområder, gir mer dybde |
| [SSR](ssr.cpp) | 3D | Screen Space Reflections |
| [Volumetric lighting](volumetric_lighting.cpp) | 3D | Lysstråler gjennom tåke/røyk |
| [Fog](fog.cpp) | 2D/3D | Tåke, atmosfære, skjuler draw distance |
| [Decals](decals.cpp) | 3D | Kulehull, blod, merker på vegger og gulv |

## Belysning og skygger

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [Directional light](directional_light.cpp) | 2D/3D | Sollys / retningslys |
| [Point light](point_light.cpp) | 2D/3D | Lys fra ett punkt |
| [Spot light](spot_light.cpp) | 2D/3D | Lommelykt / spotlight |
| [Normal mapping](normal_mapping.cpp) | 3D | Falsk detalj i lys uten mer geometri |
| [Parallax mapping](parallax_mapping.cpp) | 3D | Illusjon av dybde i materialer |
| [Displacement mapping](displacement_mapping.cpp) | 3D | Flytter faktisk geometri basert på tekstur |
| [Shadow mapping](shadow_mapping.cpp) | 3D | Skygger fra lys |
| [Cascaded shadow maps](cascaded_shadow_maps.cpp) | 3D | Bedre skygger over stor avstand |
| [Baked lighting](baked_lighting.cpp) | 2D/3D | Lys regnes ut på forhånd |
| [Dynamic lighting](dynamic_lighting.cpp) | 2D/3D | Lys beregnes i sanntid |
| [Light probes](light_probes.cpp) | 3D | Lagret indirekte lys på punkter i verden |
| [Reflection probes](reflection_probes.cpp) | 3D | Lagrede refleksjoner for blanke materialer |
| [Global illumination](global_illumination.cpp) | 3D | Indirekte lys som spretter mellom flater |
| [Clustered / tiled lighting](clustered_tiled_lighting.cpp) | 3D | Effektiv håndtering av mange lys |
| [Ray tracing](ray_tracing.cpp) | 3D | Strålesporing for realistisk lys, skygge, refleksjon |
| [Path tracing](path_tracing.cpp) | 3D | Mer realistisk, dyrere lysberegning |

## Culling og synlighet

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [Frustum culling](frustum_culling.cpp) | 2D/3D | Ikke tegn objekter utenfor kameraets synsfelt |
| [Backface culling](backface_culling.cpp) | 3D | Ikke tegn baksiden av triangles |
| [Occlusion culling](occlusion_culling.cpp) | 3D | Ikke tegn objekter skjult bak andre |
| [Hi-Z occlusion culling](hi_z_occlusion_culling.cpp) | 3D | Depth buffer mipmaps for rask occlusion |
| [GPU culling](gpu_culling.cpp) | 3D | GPU bestemmer hva som skal tegnes |
| [Distance culling](distance_culling.cpp) | 2D/3D | Ikke tegn ting som er for langt unna |
| [Chunk culling](chunk_culling.cpp) | 2D/3D | Tegn bare synlige chunks |
| [Tile culling](tile_culling.cpp) | 2D | Tegn bare tiles som er på skjermen |
| [Portal culling](portal_culling.cpp) | 3D | Tegn bare det man ser gjennom dører/portaler |
| [PVS](pvs.cpp) | 3D | Forhåndsberegnet liste over hva som kan være synlig |
| [Quadtree culling](quadtree_culling.cpp) | 2D/3D | Romdeling i 4 deler, brukt i 2D |
| [Octree culling](octree_culling.cpp) | 3D | Romdeling i 8 deler, brukt i 3D |
| [BVH culling](bvh_culling.cpp) | 2D/3D | Bounding Volume Hierarchy for rask synlighet |
| [AABB culling](aabb_culling.cpp) | 2D/3D | Axis-Aligned Bounding Box sjekk |

## Mesh og geometri

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [Index buffers](index_buffers.cpp) | 2D/3D | Gjenbruker vertices for å spare minne |
| [Vertex buffers](vertex_buffers.cpp) | 2D/3D | Lagrer vertex-data på GPU |
| [Greedy meshing](greedy_meshing.cpp) | 2D/3D | Slår sammen naboflater til større flater — voxelspill |
| [Culled meshing](culled_meshing.cpp) | 3D | Lager bare mesh for synlige voxel-sider |
| [Marching cubes](marching_cubes.cpp) | 3D | Lager glatte mesh fra voxel/density-data |
| [Dual contouring](dual_contouring.cpp) | 3D | Voxel til mesh med skarpere kanter |
| [LOD](lod.cpp) | 2D/3D | Bruk enklere modeller langt unna |
| [Impostors](impostors.cpp) | 3D | Objekter langt unna byttes til 2D-bilder |
| [Mesh simplification](mesh_simplification.cpp) | 3D | Reduserer antall triangles |
| [Meshlet rendering](meshlet_rendering.cpp) | 3D | Deler mesh i små grupper for moderne GPU-pipeline |
| [Tessellation](tessellation.cpp) | 3D | GPU deler opp flater i mer geometri |
| [Heightmap terrain](heightmap_terrain.cpp) | 3D | Terreng basert på 2D høydekart |
| [Procedural mesh generation](procedural_mesh_generation.cpp) | 2D/3D | Lage mesh med kode |
| [SDF](sdf.cpp) | 2D/3D | Form beskrives som avstand til overflate |
| [CSG](csg.cpp) | 3D | Kombinere/subtrahere former, f.eks. grave tunneler |
| [UV unwrapping](uv_unwrapping.cpp) | 3D | Koordinater for teksturer på mesh |
| [Atlas packing](atlas_packing.cpp) | 2D/3D | Pakke mange teksturer i én texture |

## Animasjon

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [Sprite animation](sprite_animation.cpp) | 2D | Bytter frames i en spritesheet |
| [Skeletal animation](skeletal_animation.cpp) | 2D/3D | Bein/skjelett styrer mesh eller sprite |
| [GPU skinning](gpu_skinning.cpp) | 3D | Animasjon av skjelett på GPU |
| [Morph targets / blend shapes](morph_targets_blend_shapes.cpp) | 3D | Ansiktsuttrykk, formendring |
| [Keyframe animation](keyframe_animation.cpp) | 2D/3D | Animasjon mellom lagrede posisjoner |
| [Animation blending](animation_blending.cpp) | 2D/3D | Blande walk/run/idle |
| [Blend tree](blend_tree.cpp) | 2D/3D | System for å blande mange animasjoner |
| [Additive animation](additive_animation.cpp) | 2D/3D | Legger en animasjon oppå en annen |
| [Inverse kinematics (IK)](inverse_kinematics_ik.cpp) | 2D/3D | Få hånd/fot til å treffe mål |
| [Foot IK](foot_ik.cpp) | 3D | Føtter tilpasser seg bakken |
| [Root motion](root_motion.cpp) | 3D | Animasjon flytter karakteren |
| [Ragdoll blending](ragdoll_blending.cpp) | 3D | Overgang fra animasjon til fysikk |
| [Procedural animation](procedural_animation.cpp) | 2D/3D | Animasjon generert med kode |

## Kollisjon og fysikk

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [AABB collision](aabb_collision.cpp) | 2D/3D | Enkel box-kollisjon uten rotasjon |
| [OBB collision](obb_collision.cpp) | 2D/3D | Box-kollisjon med rotasjon |
| [Sphere collision](sphere_collision.cpp) | 3D | Enkel kulekollisjon |
| [Capsule collision](capsule_collision.cpp) | 3D | Vanlig for spillerkarakterer |
| [Triangle mesh collision](triangle_mesh_collision.cpp) | 3D | Kollisjon mot detaljert mesh |
| [Raycasting](raycasting.cpp) | 2D/3D | Skyte en linje og sjekke hva den treffer |
| [Broad phase](broad_phase.cpp) | 2D/3D | Grov kollisjonssjekk for å finne mulige treff |
| [Narrow phase](narrow_phase.cpp) | 2D/3D | Nøyaktig kollisjonssjekk |
| [SAT](sat.cpp) | 2D/3D | Separating Axis Theorem — kollisjon mellom konvekse former |
| [GJK](gjk.cpp) | 3D | Avansert kollisjon mellom konvekse former |
| [Impulse resolution](impulse_resolution.cpp) | 2D/3D | Reaksjon etter kollisjon |
| [Rigid body physics](rigid_body_physics.cpp) | 2D/3D | Faste objekter med masse, kraft, fart |
| [Soft body physics](soft_body_physics.cpp) | 2D/3D | Myke/deformerbare objekter |
| [Ragdoll physics](ragdoll_physics.cpp) | 3D | Kroppsdeler koblet med joints |
| [Verlet integration](verlet_integration.cpp) | 2D/3D | Enkel fysikk, bra til tau og stoff |
| [Semi-implicit Euler](semi_implicit_euler.cpp) | 2D/3D | Vanlig integrasjon i spillfysikk |
| [CCD](ccd.cpp) | 2D/3D | Continuous collision detection — hindrer raske objekter i å gå gjennom vegger |
| [Character controller](character_controller.cpp) | 2D/3D | Spillerbevegelse uten full rigidbody |
| [Trigger volumes](trigger_volumes.cpp) | 2D/3D | Områder som aktiverer events uten fysisk stopp |

## Kamera og input

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [Game loop](game_loop.cpp) | 2D/3D | Hovedløkken: input → update → render |
| [Fixed timestep](fixed_timestep.cpp) | 2D/3D | Stabil fysikk uavhengig av FPS |
| [Delta time](delta_time.cpp) | 2D/3D | Gjør bevegelse lik på rask/treg PC |
| [Input mapping](input_mapping.cpp) | 2D/3D | Binder handlinger til taster/knapper |
| [Orthographic camera](orthographic_camera.cpp) | 2D/3D | Ingen perspektiv — 2D/isometrisk |
| [Perspective camera](perspective_camera.cpp) | 3D | Vanlig 3D-kamera |
| [First-person camera](first_person_camera.cpp) | 3D | FPS-kamera |
| [Third-person camera](third_person_camera.cpp) | 3D | Kamera bak spiller |
| [Orbit camera](orbit_camera.cpp) | 3D | Kamera roterer rundt objekt |
| [Free-fly camera](free_fly_camera.cpp) | 3D | Debug/fly-kamera |
| [Mouse look](mouse_look.cpp) | 3D | Kamera styres med mus |
| [Camera smoothing](camera_smoothing.cpp) | 2D/3D | Mykere kamerabevegelse |
| [Camera shake](camera_shake.cpp) | 2D/3D | Eksplosjoner, slag, effekt |
| [Camera collision](camera_collision.cpp) | 3D | Hindrer kamera i å gå gjennom vegger |
| [Ray picking](ray_picking.cpp) | 3D | Museklikk blir ray inn i 3D-verden |
| [Screen-to-world](screen_to_world.cpp) | 2D/3D | Konverterer musposisjon til verdenskoordinater |

## AI og gameplay

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [FSM](fsm.cpp) | 2D/3D | Finite State Machine — idle, chase, attack, flee |
| [Behavior tree](behavior_tree.cpp) | 2D/3D | Mer avansert AI-logikk |
| [Utility AI](utility_ai.cpp) | 2D/3D | AI velger handling basert på nytte/poeng |
| [GOAP](goap.cpp) | 2D/3D | Goal Oriented Action Planning |
| [Navmesh](navmesh.cpp) | 3D | AI finner vei på gangbare flater |
| [A*](a_star.cpp) | 2D/3D | Klassisk pathfinding |
| [Flow fields](flow_fields.cpp) | 2D/3D | Mange enheter beveger seg mot samme mål |
| [Steering behaviors](steering_behaviors.cpp) | 2D/3D | Seek, flee, arrive, wander, flocking |
| [Flocking / Boids](flocking_boids.cpp) | 2D/3D | Flokkatferd for fugler, fisk, enheter |
| [Line of sight](line_of_sight.cpp) | 2D/3D | AI ser om den har fri sikt |
| [Influence maps](influence_maps.cpp) | 2D/3D | Kart over fare, kontroll, ressurser |
| [Blackboard system](blackboard_system.cpp) | 2D/3D | Delt minne for AI-agenter |
| [Spawn system](spawn_system.cpp) | 2D/3D | Kontrollerer hvor/når fiender dukker opp |
| [Director system](director_system.cpp) | 2D/3D | Justerer vanskelighetsgrad dynamisk |

## Verden og streaming

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [Chunking](chunking.cpp) | 2D/3D | Dele verden i biter/chunks |
| [World streaming](world_streaming.cpp) | 2D/3D | Laster inn/ut verden mens spilleren beveger seg |
| [Async loading](async_loading.cpp) | 2D/3D | Laste assets uten å stoppe spillet |
| [Floating origin](floating_origin.cpp) | 3D | Flytter verden rundt spilleren — unngår float-feil i store verdener |
| [Scene graph](scene_graph.cpp) | 2D/3D | Hierarki av objekter med parent/child |
| [Spatial hash](spatial_hash.cpp) | 2D/3D | Deler verden i celler for raske søk |
| [Octree](octree.cpp) | 3D | Romdeling i 8 deler for 3D-verden |
| [Quadtree](quadtree.cpp) | 2D | Romdeling i 4 deler for 2D-verden |
| [Terrain clipmaps](terrain_clipmaps.cpp) | 3D | Effektivt terreng rundt kamera |
| [Virtual texturing](virtual_texturing.cpp) | 3D | Streamer teksturdeler etter behov |
| [Asset hot-reloading](asset_hot_reloading.cpp) | 2D/3D | Endre shader/tekstur/modell mens spillet kjører |

## Prosedural generering

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [Seeded random](seeded_random.cpp) | 2D/3D | Samme seed gir samme verden |
| [Perlin / Simplex noise](perlin_simplex_noise.cpp) | 2D/3D | Myke tilfeldige mønstre for terreng og teksturer |
| [Fractal noise (FBM)](fractal_noise_fbm.cpp) | 2D/3D | Flere noise-lag for mer naturlig variasjon |
| [Domain warping](domain_warping.cpp) | 2D/3D | Forvrenger noise for mer organisk form |
| [Voronoi noise](voronoi_noise.cpp) | 2D/3D | Celleaktige mønstre, biomer, stein |
| [Cellular automata](cellular_automata.cpp) | 2D/3D | Huler, grotter, organisk struktur |
| [Wave Function Collapse](wave_function_collapse.cpp) | 2D/3D | Lager mønstre basert på naboregjer |
| [L-systems](l_systems.cpp) | 2D/3D | Trær, planter, greinstruktur |
| [Biome generation](biome_generation.cpp) | 2D/3D | Gress, ørken, snø, fjell |
| [Hydraulic erosion](hydraulic_erosion.cpp) | 3D | Vann former terreng realistisk |
| [Poisson disk sampling](poisson_disk_sampling.cpp) | 2D/3D | Plasserer objekter med jevn avstand |
| [Scatter system](scatter_system.cpp) | 2D/3D | Plasserer trær, stein, gress |

## Engine-arkitektur

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [ECS](ecs.cpp) | 2D/3D | Entity Component System — veldig fleksibelt |
| [GameObject + Component](gameobject_component.cpp) | 2D/3D | Unity-lignende objektmodell |
| [Object pooling](object_pooling.cpp) | 2D/3D | Gjenbruk objekter i stedet for ny/delete |
| [Event system](event_system.cpp) | 2D/3D | Objekter sender og mottar hendelser |
| [Message bus](message_bus.cpp) | 2D/3D | Global kommunikasjon mellom systemer |
| [Resource manager](resource_manager.cpp) | 2D/3D | Laster og eier assets |
| [Handle system](handle_system.cpp) | 2D/3D | Trygge referanser til ressurser/objekter |
| [Serialization](serialization.cpp) | 2D/3D | Lagre/lese data til fil |
| [Job system](job_system.cpp) | 2D/3D | Kjør arbeid parallelt på flere CPU-kjerner |
| [Task graph](task_graph.cpp) | 2D/3D | Avhengigheter mellom jobber |
| [Render graph](render_graph.cpp) | 3D | Moderne system for render passes og ressurser |
| [Command buffer](command_buffer.cpp) | 2D/3D | Samler render-kommandoer før utføring |
| [Double buffering](double_buffering.cpp) | 2D/3D | To buffere for trygg oppdatering/tegning |
| [Memory arenas](memory_arenas.cpp) | 2D/3D | Rask spesialisert minnehåndtering |
| [Frame allocator](frame_allocator.cpp) | 2D/3D | Midlertidig minne som nullstilles hver frame |
| [Dependency injection](dependency_injection.cpp) | 2D/3D | Renere måte å gi systemer avhengigheter |
| [Plugin system](plugin_system.cpp) | 2D/3D | Utvid engine med moduler |

## UI og editor

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [Immediate mode UI](immediate_mode_ui.cpp) | 2D | Debug/editor UI, f.eks. Dear ImGui |
| [Retained mode UI](retained_mode_ui.cpp) | 2D | UI-elementer eksisterer over tid |
| [Nine-slice scaling](nine_slice_scaling.cpp) | 2D | Skalerbare UI-paneler uten stygge hjørner |
| [SDF fonts](sdf_fonts.cpp) | 2D/3D | Skarp tekst i alle størrelser |
| [HUD system](hud_system.cpp) | 2D | Helse, ammo, minimap |
| [Inventory UI](inventory_ui.cpp) | 2D | Slots, drag/drop |
| [Menu stack](menu_stack.cpp) | 2D | Pausemeny, settings, popups |
| [Editor gizmos](editor_gizmos.cpp) | 2D/3D | Flytte/rotere/skalere objekter i editor |
| [Inspector panel](inspector_panel.cpp) | 2D | Vise og endre komponentverdier |
| [Scene view](scene_view.cpp) | 3D | Editor-kamera i verden |
| [Play mode](play_mode.cpp) | 2D/3D | Kjøre spillet inni editoren |

## Lyd

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [2D audio](audio_2d.cpp) | 2D/3D | UI-lyder, musikk, globale lyder |
| [3D positional audio](audio_3d_positional.cpp) | 3D | Lyd fra posisjon i verden |
| [Audio attenuation](audio_attenuation.cpp) | 3D | Lyd blir svakere med avstand |
| [Reverb zones](reverb_zones.cpp) | 3D | Romklang i ulike områder |
| [Occlusion audio](occlusion_audio.cpp) | 3D | Lyd dempes bak vegger |
| [Audio mixer](audio_mixer.cpp) | 2D/3D | Volumgrupper: musikk, SFX, dialog |
| [Dynamic music](dynamic_music.cpp) | 2D/3D | Musikk endrer seg etter gameplay |
| [Sound pooling](sound_pooling.cpp) | 2D/3D | Gjenbruk lydkilder for ytelse |
| [Streaming music](streaming_music.cpp) | 2D/3D | Musikk streames fra disk |

## Nettverk

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [Client-server](client_server.cpp) | 2D/3D | Server bestemmer sannheten |
| [Client prediction](client_prediction.cpp) | 2D/3D | Klienten gjetter bevegelse før server svarer |
| [Server reconciliation](server_reconciliation.cpp) | 2D/3D | Klienten korrigeres etter serverdata |
| [Interpolation](interpolation.cpp) | 2D/3D | Jevner ut andre spilleres bevegelse |
| [Extrapolation](extrapolation.cpp) | 2D/3D | Gjetter videre bevegelse når pakker mangler |
| [Lag compensation](lag_compensation.cpp) | 2D/3D | Treffer basert på hva spilleren så da han skjøt |
| [Rollback netcode](rollback_netcode.cpp) | 2D/3D | Spoler tilbake og simulerer igjen — fighting games |
| [Delta compression](delta_compression.cpp) | 2D/3D | Sender bare endringer i state |
| [Interest management](interest_management.cpp) | 2D/3D | Sender bare relevante objekter til hver spiller |
| [RPC system](rpc_system.cpp) | 2D/3D | Kalle funksjoner over nett |
| [Snapshot replication](snapshot_replication.cpp) | 2D/3D | Server sender tilstandsbilder |

## Matte og transformasjoner

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [Model/View/Projection](model_view_projection.cpp) | 3D | Transformasjonskjeden fra objekt til skjerm |
| [Quaternions](quaternions.cpp) | 3D | Rotasjon uten gimbal lock |
| [Euler angles](euler_angles.cpp) | 3D | Pitch/yaw/roll — enkelt, men kan gi gimbal lock |
| [Lerp / Slerp](lerp_slerp.cpp) | 2D/3D | Myke overganger for posisjon og rotasjon |
| [Dot product](dot_product.cpp) | 2D/3D | Vinkel, lys, om noe peker samme vei |
| [Cross product](cross_product.cpp) | 3D | Finne normal eller sidevektor |
| [Bezier curves / splines](bezier_curves_splines.cpp) | 2D/3D | Kurver for animasjon, kamera, veier |
| [Barycentric coordinates](barycentric_coordinates.cpp) | 3D | Punkt inne i triangle, terrenghøyde |
| [Ray-triangle intersection](ray_triangle_intersection.cpp) | 3D | Picking og kollisjon |
| [Frustum planes](frustum_planes.cpp) | 3D | Brukes i frustum culling |
| [Noise functions](noise_functions.cpp) | 2D/3D | Terreng, teksturer, prosedural generering |

## Debugging og profiling

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [Debug draw](debug_draw.cpp) | 2D/3D | Tegne linjer, bokser, kollisjon, navmesh |
| [Wireframe mode](wireframe_mode.cpp) | 3D | Se mesh-struktur |
| [Frame time graph](frame_time_graph.cpp) | 2D/3D | Viser ms per frame |
| [GPU timing queries](gpu_timing_queries.cpp) | 2D/3D | Måler GPU-pass |
| [RenderDoc](renderdoc.cpp) | 2D/3D | Debugger GPU og rendering |
| [CVar system](cvar_system.cpp) | 2D/3D | Console variables for tuning mens spillet kjører |
| [Assert system](assert_system.cpp) | 2D/3D | Stopper ved ugyldige tilstander |
| [Replay system](replay_system.cpp) | 2D/3D | Spille av input/gameplay for debugging |
| [Hot reload shaders](hot_reload_shaders.cpp) | 2D/3D | Endre shader uten restart |
| [Logging system](logging_system.cpp) | 2D/3D | Skrive info/warnings/errors |

## Saving og dataformat

| Teknikk | 2D/3D | Beskrivelse |
|---|---|---|
| [Save game system](save_game_system.cpp) | 2D/3D | Lagre progresjon |
| [Checkpoint system](checkpoint_system.cpp) | 2D/3D | Mellomlagre progresjon |
| [Binary serialization](binary_serialization.cpp) | 2D/3D | Rask/liten lagring |
| [JSON serialization](json_serialization.cpp) | 2D/3D | Lesbart dataformat |
| [Versioned save files](versioned_save_files.cpp) | 2D/3D | Gamle saves kan fortsatt leses |
| [Autosave](autosave.cpp) | 2D/3D | Automatisk lagring |
| [Chunk save format](chunk_save_format.cpp) | 2D/3D | Lagre world chunks separat |
