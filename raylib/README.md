# Game engine snippets (raylib)

Minimal **raylib** (C) examples demonstrating the core of common game engine techniques. Each file is 20–60 lines of pseudo-code without full engine setup.

**244 techniques** across **18 categories**.

## How to use

- Open a `.c` file to see the core logic for one technique
- Look for `// <--` in the code — it marks the key part
- Files are **not** meant to compile as-is; they show the pattern you'd implement in a real engine
- Filenames are `snake_case` and match across folders (e.g. `deferred_rendering.c`)

## Contents

- [Rendering](#rendering) (25)
- [Anti-aliasing and visual effects](#anti-aliasing-and-visual-effects) (11)
- [Lighting and shadows](#lighting-and-shadows) (16)
- [Culling and visibility](#culling-and-visibility) (14)
- [Mesh and geometry](#mesh-and-geometry) (17)
- [Animation](#animation) (13)
- [Collision and physics](#collision-and-physics) (19)
- [Camera and input](#camera-and-input) (16)
- [AI and gameplay](#ai-and-gameplay) (14)
- [World and streaming](#world-and-streaming) (11)
- [Procedural generation](#procedural-generation) (12)
- [Engine architecture](#engine-architecture) (17)
- [UI and editor](#ui-and-editor) (11)
- [Audio](#audio) (9)
- [Networking](#networking) (11)
- [Math and transforms](#math-and-transforms) (11)
- [Debugging and profiling](#debugging-and-profiling) (10)
- [Saving and data formats](#saving-and-data-formats) (7)

---

## Rendering

| Technique | 2D/3D | Description |
|---|---|---|
| [Sprite rendering](sprite_rendering.c) | 2D | Draw 2D images, characters, UI, tiles, effects |
| [Tilemap rendering](tilemap_rendering.c) | 2D | Grid world with tiles (Terraria, Zelda, Stardew) |
| [Pixel art rendering](pixel_art_rendering.c) | 2D | Preserves crisp pixels without blur |
| [Isometric rendering](isometric_rendering.c) | 2D/3D | Angled camera view — city builders, Diablo |
| [Mesh rendering](mesh_rendering.c) | 3D | Draw 3D models made of vertices and triangles |
| [Forward rendering](forward_rendering.c) | 3D | Each object is drawn with lighting applied directly |
| [Deferred rendering](deferred_rendering.c) | 3D | Store in G-buffer, compute lighting afterward |
| [Hybrid rendering](hybrid_rendering.c) | 3D | Blend of forward and deferred rendering |
| [PBR](pbr.c) | 3D | Realistic materials with roughness, metallic, albedo, normal maps |
| [Toon / cel shading](toon_cel_shading.c) | 2D/3D | Cartoon-style graphics |
| [Low-poly shading](low_poly_shading.c) | 3D | Style where flat surfaces and simple shapes stand out |
| [Billboarding](billboarding.c) | 3D | 2D sprite that always faces the camera |
| [Skybox / skydome](skybox_skydome.c) | 3D | Sky surrounding the world |
| [Terrain rendering](terrain_rendering.c) | 3D | Draw landscapes, mountains, hills, valleys |
| [Water rendering](water_rendering.c) | 2D/3D | Water with reflection, waves, transparency |
| [Particle rendering](particle_rendering.c) | 2D/3D | Smoke, fire, dust, sparks, magic |
| [Batch rendering](batch_rendering.c) | 2D/3D | Batch many draw calls into fewer for better performance |
| [Instancing](instancing.c) | 2D/3D | Draw many identical objects with one draw call |
| [Render-to-texture](render_to_texture.c) | 2D/3D | Render to texture instead of directly to screen |
| [Post-processing](post_processing.c) | 2D/3D | Bloom, blur, vignette, color grading after rendering |
| [HDR rendering](hdr_rendering.c) | 3D | Brightness above 0–1 range, enables better bloom and lighting |
| [Tone mapping](tone_mapping.c) | 3D | Converts HDR to standard display image |
| [Gamma correction](gamma_correction.c) | 2D/3D | Correct light and color display |
| [Text rendering](text_rendering.c) | 2D/3D | Draw text, menus, debug info |
| [UI rendering](ui_rendering.c) | 2D | Buttons, menus, HUD, inventory |

## Anti-aliasing and visual effects

| Technique | 2D/3D | Description |
|---|---|---|
| [MSAA](msaa.c) | 3D | Classic anti-aliasing on geometry |
| [FXAA](fxaa.c) | 2D/3D | Fast screen-space anti-aliasing |
| [TAA](taa.c) | 3D | Temporal anti-aliasing — uses previous frames |
| [Motion blur](motion_blur.c) | 3D | Motion blur |
| [Depth of field](depth_of_field.c) | 3D | Camera focus, blurry background |
| [Bloom](bloom.c) | 2D/3D | Bright lights glow |
| [Ambient occlusion / SSAO](ambient_occlusion_ssao.c) | 3D | Darker contact areas, adds depth |
| [SSR](ssr.c) | 3D | Screen Space Reflections |
| [Volumetric lighting](volumetric_lighting.c) | 3D | Light rays through fog/smoke |
| [Fog](fog.c) | 2D/3D | Fog, atmosphere, hides draw distance |
| [Decals](decals.c) | 3D | Bullet holes, blood, marks on walls and floors |

## Lighting and shadows

| Technique | 2D/3D | Description |
|---|---|---|
| [Directional light](directional_light.c) | 2D/3D | Sunlight / directional light |
| [Point light](point_light.c) | 2D/3D | Light from a single point |
| [Spot light](spot_light.c) | 2D/3D | Flashlight / spotlight |
| [Normal mapping](normal_mapping.c) | 3D | Fake surface detail in lighting without extra geometry |
| [Parallax mapping](parallax_mapping.c) | 3D | Illusion of depth in materials |
| [Displacement mapping](displacement_mapping.c) | 3D | Displaces actual geometry based on texture |
| [Shadow mapping](shadow_mapping.c) | 3D | Shadows from lights |
| [Cascaded shadow maps](cascaded_shadow_maps.c) | 3D | Better shadows over long distances |
| [Baked lighting](baked_lighting.c) | 2D/3D | Lighting computed in advance |
| [Dynamic lighting](dynamic_lighting.c) | 2D/3D | Lighting computed in real time |
| [Light probes](light_probes.c) | 3D | Stored indirect light at points in the world |
| [Reflection probes](reflection_probes.c) | 3D | Stored reflections for glossy materials |
| [Global illumination](global_illumination.c) | 3D | Indirect light bouncing between surfaces |
| [Clustered / tiled lighting](clustered_tiled_lighting.c) | 3D | Efficient handling of many lights |
| [Ray tracing](ray_tracing.c) | 3D | Ray tracing for realistic light, shadows, reflection |
| [Path tracing](path_tracing.c) | 3D | More realistic, more expensive lighting |

## Culling and visibility

| Technique | 2D/3D | Description |
|---|---|---|
| [Frustum culling](frustum_culling.c) | 2D/3D | Do not draw objects outside the camera view |
| [Backface culling](backface_culling.c) | 3D | Do not draw the back side of triangles |
| [Occlusion culling](occlusion_culling.c) | 3D | Do not draw objects hidden behind others |
| [Hi-Z occlusion culling](hi_z_occlusion_culling.c) | 3D | Depth buffer mipmaps for fast occlusion |
| [GPU culling](gpu_culling.c) | 3D | GPU decides what to draw |
| [Distance culling](distance_culling.c) | 2D/3D | Do not draw things that are too far away |
| [Chunk culling](chunk_culling.c) | 2D/3D | Draw only visible chunks |
| [Tile culling](tile_culling.c) | 2D | Draw only tiles on screen |
| [Portal culling](portal_culling.c) | 3D | Draw only what is visible through doors/portals |
| [PVS](pvs.c) | 3D | Precomputed list of what may be visible |
| [Quadtree culling](quadtree_culling.c) | 2D/3D | Space partitioned into 4 parts, used in 2D |
| [Octree culling](octree_culling.c) | 3D | Space partitioned into 8 parts, used in 3D |
| [BVH culling](bvh_culling.c) | 2D/3D | Bounding Volume Hierarchy for fast visibility queries |
| [AABB culling](aabb_culling.c) | 2D/3D | Axis-Aligned Bounding Box test |

## Mesh and geometry

| Technique | 2D/3D | Description |
|---|---|---|
| [Index buffers](index_buffers.c) | 2D/3D | Reuses vertices to save memory |
| [Vertex buffers](vertex_buffers.c) | 2D/3D | Stores vertex data on the GPU |
| [Greedy meshing](greedy_meshing.c) | 2D/3D | Merges adjacent faces into larger quads — voxel games |
| [Culled meshing](culled_meshing.c) | 3D | Builds mesh only for visible voxel faces |
| [Marching cubes](marching_cubes.c) | 3D | Builds smooth meshes from voxel/density data |
| [Dual contouring](dual_contouring.c) | 3D | Voxel to mesh with sharper edges |
| [LOD](lod.c) | 2D/3D | Use simpler models far away |
| [Impostors](impostors.c) | 3D | Distant objects replaced with 2D images |
| [Mesh simplification](mesh_simplification.c) | 3D | Reduces triangle count |
| [Meshlet rendering](meshlet_rendering.c) | 3D | Splits mesh into small groups for modern GPU pipelines |
| [Tessellation](tessellation.c) | 3D | GPU subdivides surfaces into more geometry |
| [Heightmap terrain](heightmap_terrain.c) | 3D | Terrain based on a 2D heightmap |
| [Procedural mesh generation](procedural_mesh_generation.c) | 2D/3D | Generate mesh with code |
| [SDF](sdf.c) | 2D/3D | Shape defined as distance to surface |
| [CSG](csg.c) | 3D | Combine/subtract shapes, e.g. digging tunnels |
| [UV unwrapping](uv_unwrapping.c) | 3D | Texture coordinates on mesh |
| [Atlas packing](atlas_packing.c) | 2D/3D | Pack many textures into one atlas |

## Animation

| Technique | 2D/3D | Description |
|---|---|---|
| [Sprite animation](sprite_animation.c) | 2D | Cycles frames in a spritesheet |
| [Skeletal animation](skeletal_animation.c) | 2D/3D | Bones/skeleton drive mesh or sprite |
| [GPU skinning](gpu_skinning.c) | 3D | Skeleton animation on the GPU |
| [Morph targets / blend shapes](morph_targets_blend_shapes.c) | 3D | Facial expressions, shape morphing |
| [Keyframe animation](keyframe_animation.c) | 2D/3D | Animation between stored poses |
| [Animation blending](animation_blending.c) | 2D/3D | Blend walk/run/idle |
| [Blend tree](blend_tree.c) | 2D/3D | System for blending many animations |
| [Additive animation](additive_animation.c) | 2D/3D | Layers one animation on top of another |
| [Inverse kinematics (IK)](inverse_kinematics_ik.c) | 2D/3D | Make hand/foot reach a target |
| [Foot IK](foot_ik.c) | 3D | Feet conform to the ground |
| [Root motion](root_motion.c) | 3D | Animation moves the character |
| [Ragdoll blending](ragdoll_blending.c) | 3D | Transition from animation to physics |
| [Procedural animation](procedural_animation.c) | 2D/3D | Animation generated with code |

## Collision and physics

| Technique | 2D/3D | Description |
|---|---|---|
| [AABB collision](aabb_collision.c) | 2D/3D | Simple box collision without rotation |
| [OBB collision](obb_collision.c) | 2D/3D | Box collision with rotation |
| [Sphere collision](sphere_collision.c) | 3D | Simple sphere collision |
| [Capsule collision](capsule_collision.c) | 3D | Common for player characters |
| [Triangle mesh collision](triangle_mesh_collision.c) | 3D | Collision against detailed mesh |
| [Raycasting](raycasting.c) | 2D/3D | Cast a line and check what it hits |
| [Broad phase](broad_phase.c) | 2D/3D | Broad collision check to find possible hits |
| [Narrow phase](narrow_phase.c) | 2D/3D | Precise collision check |
| [SAT](sat.c) | 2D/3D | Separating Axis Theorem — collision between convex shapes |
| [GJK](gjk.c) | 3D | Advanced collision between convex shapes |
| [Impulse resolution](impulse_resolution.c) | 2D/3D | Response after collision |
| [Rigid body physics](rigid_body_physics.c) | 2D/3D | Rigid objects with mass, force, velocity |
| [Soft body physics](soft_body_physics.c) | 2D/3D | Soft/deformable objects |
| [Ragdoll physics](ragdoll_physics.c) | 3D | Body parts connected with joints |
| [Verlet integration](verlet_integration.c) | 2D/3D | Simple physics, good for ropes and cloth |
| [Semi-implicit Euler](semi_implicit_euler.c) | 2D/3D | Common integration in game physics |
| [CCD](ccd.c) | 2D/3D | Continuous collision detection — prevents fast objects tunneling through walls |
| [Character controller](character_controller.c) | 2D/3D | Player movement without full rigid body |
| [Trigger volumes](trigger_volumes.c) | 2D/3D | Areas that trigger events without physical blocking |

## Camera and input

| Technique | 2D/3D | Description |
|---|---|---|
| [Game loop](game_loop.c) | 2D/3D | Main loop: input → update → render |
| [Fixed timestep](fixed_timestep.c) | 2D/3D | Stable physics independent of FPS |
| [Delta time](delta_time.c) | 2D/3D | Makes movement consistent on fast/slow PCs |
| [Input mapping](input_mapping.c) | 2D/3D | Binds actions to keys/buttons |
| [Orthographic camera](orthographic_camera.c) | 2D/3D | No perspective — 2D/isometric |
| [Perspective camera](perspective_camera.c) | 3D | Standard 3D camera |
| [First-person camera](first_person_camera.c) | 3D | FPS camera |
| [Third-person camera](third_person_camera.c) | 3D | Camera behind the player |
| [Orbit camera](orbit_camera.c) | 3D | Camera orbits an object |
| [Free-fly camera](free_fly_camera.c) | 3D | Debug/free-fly camera |
| [Mouse look](mouse_look.c) | 3D | Camera controlled with mouse |
| [Camera smoothing](camera_smoothing.c) | 2D/3D | Smoother camera movement |
| [Camera shake](camera_shake.c) | 2D/3D | Explosions, impacts, effects |
| [Camera collision](camera_collision.c) | 3D | Prevents camera clipping through walls |
| [Ray picking](ray_picking.c) | 3D | Mouse click becomes a ray into the 3D world |
| [Screen-to-world](screen_to_world.c) | 2D/3D | Converts mouse position to world coordinates |

## AI and gameplay

| Technique | 2D/3D | Description |
|---|---|---|
| [FSM](fsm.c) | 2D/3D | Finite State Machine — idle, chase, attack, flee |
| [Behavior tree](behavior_tree.c) | 2D/3D | More advanced AI logic |
| [Utility AI](utility_ai.c) | 2D/3D | AI picks actions based on utility/score |
| [GOAP](goap.c) | 2D/3D | Goal Oriented Action Planning |
| [Navmesh](navmesh.c) | 3D | AI finds paths on walkable surfaces |
| [A*](a_star.c) | 2D/3D | Classic pathfinding |
| [Flow fields](flow_fields.c) | 2D/3D | Many units move toward the same goal |
| [Steering behaviors](steering_behaviors.c) | 2D/3D | Seek, flee, arrive, wander, flocking |
| [Flocking / Boids](flocking_boids.c) | 2D/3D | Flocking behavior for birds, fish, units |
| [Line of sight](line_of_sight.c) | 2D/3D | AI checks whether it has clear line of sight |
| [Influence maps](influence_maps.c) | 2D/3D | Maps of threat, control, resources |
| [Blackboard system](blackboard_system.c) | 2D/3D | Shared memory for AI agents |
| [Spawn system](spawn_system.c) | 2D/3D | Controls where/when enemies spawn |
| [Director system](director_system.c) | 2D/3D | Adjusts difficulty dynamically |

## World and streaming

| Technique | 2D/3D | Description |
|---|---|---|
| [Chunking](chunking.c) | 2D/3D | Split the world into chunks |
| [World streaming](world_streaming.c) | 2D/3D | Load/unload world as the player moves |
| [Async loading](async_loading.c) | 2D/3D | Load assets without stopping the game |
| [Floating origin](floating_origin.c) | 3D | Rebases world around player — avoids float precision issues |
| [Scene graph](scene_graph.c) | 2D/3D | Hierarchy of objects with parent/child |
| [Spatial hash](spatial_hash.c) | 2D/3D | Divides world into cells for fast queries |
| [Octree](octree.c) | 3D | 8-way space partition for 3D worlds |
| [Quadtree](quadtree.c) | 2D | 4-way space partition for 2D worlds |
| [Terrain clipmaps](terrain_clipmaps.c) | 3D | Efficient terrain around the camera |
| [Virtual texturing](virtual_texturing.c) | 3D | Streams texture tiles on demand |
| [Asset hot-reloading](asset_hot_reloading.c) | 2D/3D | Change shader/texture/model while the game runs |

## Procedural generation

| Technique | 2D/3D | Description |
|---|---|---|
| [Seeded random](seeded_random.c) | 2D/3D | Same seed produces the same world |
| [Perlin / Simplex noise](perlin_simplex_noise.c) | 2D/3D | Smooth random patterns for terrain and textures |
| [Fractal noise (FBM)](fractal_noise_fbm.c) | 2D/3D | Multiple noise layers for more natural variation |
| [Domain warping](domain_warping.c) | 2D/3D | Warps noise for more organic shapes |
| [Voronoi noise](voronoi_noise.c) | 2D/3D | Cell-like patterns, biomes, rock |
| [Cellular automata](cellular_automata.c) | 2D/3D | Caves, caverns, organic structure |
| [Wave Function Collapse](wave_function_collapse.c) | 2D/3D | Generates patterns based on neighbor rules |
| [L-systems](l_systems.c) | 2D/3D | Trees, plants, branch structure |
| [Biome generation](biome_generation.c) | 2D/3D | Grass, desert, snow, mountains |
| [Hydraulic erosion](hydraulic_erosion.c) | 3D | Water shapes terrain realistically |
| [Poisson disk sampling](poisson_disk_sampling.c) | 2D/3D | Places objects at even spacing |
| [Scatter system](scatter_system.c) | 2D/3D | Places trees, rocks, grass |

## Engine architecture

| Technique | 2D/3D | Description |
|---|---|---|
| [ECS](ecs.c) | 2D/3D | Entity Component System — highly flexible |
| [GameObject + Component](gameobject_component.c) | 2D/3D | Unity-like object model |
| [Object pooling](object_pooling.c) | 2D/3D | Reuse objects instead of allocate/delete |
| [Event system](event_system.c) | 2D/3D | Objects send and receive events |
| [Message bus](message_bus.c) | 2D/3D | Global communication between systems |
| [Resource manager](resource_manager.c) | 2D/3D | Loads and owns assets |
| [Handle system](handle_system.c) | 2D/3D | Safe references to resources/objects |
| [Serialization](serialization.c) | 2D/3D | Save/load data to file |
| [Job system](job_system.c) | 2D/3D | Run work in parallel across CPU cores |
| [Task graph](task_graph.c) | 2D/3D | Dependencies between jobs |
| [Render graph](render_graph.c) | 3D | Modern system for render passes and resources |
| [Command buffer](command_buffer.c) | 2D/3D | Records render commands before execution |
| [Double buffering](double_buffering.c) | 2D/3D | Two buffers for safe update/draw |
| [Memory arenas](memory_arenas.c) | 2D/3D | Fast specialized memory management |
| [Frame allocator](frame_allocator.c) | 2D/3D | Temporary memory reset each frame |
| [Dependency injection](dependency_injection.c) | 2D/3D | Cleaner way to provide system dependencies |
| [Plugin system](plugin_system.c) | 2D/3D | Extend the engine with modules |

## UI and editor

| Technique | 2D/3D | Description |
|---|---|---|
| [Immediate mode UI](immediate_mode_ui.c) | 2D | Debug/editor UI, e.g. Dear ImGui |
| [Retained mode UI](retained_mode_ui.c) | 2D | UI elements persist over time |
| [Nine-slice scaling](nine_slice_scaling.c) | 2D | Scalable UI panels without ugly corners |
| [SDF fonts](sdf_fonts.c) | 2D/3D | Sharp text at any size |
| [HUD system](hud_system.c) | 2D | Health, ammo, minimap |
| [Inventory UI](inventory_ui.c) | 2D | Slots, drag/drop |
| [Menu stack](menu_stack.c) | 2D | Pause menu, settings, popups |
| [Editor gizmos](editor_gizmos.c) | 2D/3D | Move/rotate/scale objects in the editor |
| [Inspector panel](inspector_panel.c) | 2D | View and edit component values |
| [Scene view](scene_view.c) | 3D | Editor camera in the world |
| [Play mode](play_mode.c) | 2D/3D | Run the game inside the editor |

## Audio

| Technique | 2D/3D | Description |
|---|---|---|
| [2D audio](audio_2d.c) | 2D/3D | UI sounds, music, global sounds |
| [3D positional audio](audio_3d_positional.c) | 3D | Sound from a position in the world |
| [Audio attenuation](audio_attenuation.c) | 3D | Sound gets quieter with distance |
| [Reverb zones](reverb_zones.c) | 3D | Reverb in different areas |
| [Occlusion audio](occlusion_audio.c) | 3D | Sound muffled behind walls |
| [Audio mixer](audio_mixer.c) | 2D/3D | Volume groups: music, SFX, dialogue |
| [Dynamic music](dynamic_music.c) | 2D/3D | Music changes based on gameplay |
| [Sound pooling](sound_pooling.c) | 2D/3D | Reuse sound sources for performance |
| [Streaming music](streaming_music.c) | 2D/3D | Music streamed from disk |

## Networking

| Technique | 2D/3D | Description |
|---|---|---|
| [Client-server](client_server.c) | 2D/3D | Server is the source of truth |
| [Client prediction](client_prediction.c) | 2D/3D | Client predicts movement before server responds |
| [Server reconciliation](server_reconciliation.c) | 2D/3D | Client corrected after server data arrives |
| [Interpolation](interpolation.c) | 2D/3D | Smooths other players' movement |
| [Extrapolation](extrapolation.c) | 2D/3D | Predicts continued movement when packets are missing |
| [Lag compensation](lag_compensation.c) | 2D/3D | Hits based on what the shooter saw when firing |
| [Rollback netcode](rollback_netcode.c) | 2D/3D | Rewinds and resimulates — fighting games |
| [Delta compression](delta_compression.c) | 2D/3D | Sends only state changes |
| [Interest management](interest_management.c) | 2D/3D | Sends only relevant objects to each player |
| [RPC system](rpc_system.c) | 2D/3D | Call functions over the network |
| [Snapshot replication](snapshot_replication.c) | 2D/3D | Server sends state snapshots |

## Math and transforms

| Technique | 2D/3D | Description |
|---|---|---|
| [Model/View/Projection](model_view_projection.c) | 3D | Transform chain from object to screen |
| [Quaternions](quaternions.c) | 3D | Rotation without gimbal lock |
| [Euler angles](euler_angles.c) | 3D | Pitch/yaw/roll — simple but can gimbal lock |
| [Lerp / Slerp](lerp_slerp.c) | 2D/3D | Smooth transitions for position and rotation |
| [Dot product](dot_product.c) | 2D/3D | Angle, lighting, whether things point the same way |
| [Cross product](cross_product.c) | 3D | Find normal or side vector |
| [Bezier curves / splines](bezier_curves_splines.c) | 2D/3D | Curves for animation, camera, paths |
| [Barycentric coordinates](barycentric_coordinates.c) | 3D | Point inside triangle, terrain height |
| [Ray-triangle intersection](ray_triangle_intersection.c) | 3D | Picking and collision |
| [Frustum planes](frustum_planes.c) | 3D | Used in frustum culling |
| [Noise functions](noise_functions.c) | 2D/3D | Terrain, textures, procedural generation |

## Debugging and profiling

| Technique | 2D/3D | Description |
|---|---|---|
| [Debug draw](debug_draw.c) | 2D/3D | Draw lines, boxes, collision, navmesh |
| [Wireframe mode](wireframe_mode.c) | 3D | See mesh structure |
| [Frame time graph](frame_time_graph.c) | 2D/3D | Shows ms per frame |
| [GPU timing queries](gpu_timing_queries.c) | 2D/3D | Measures GPU passes |
| [RenderDoc](renderdoc.c) | 2D/3D | Debug GPU and rendering |
| [CVar system](cvar_system.c) | 2D/3D | Console variables for runtime tuning |
| [Assert system](assert_system.c) | 2D/3D | Stops on invalid states |
| [Replay system](replay_system.c) | 2D/3D | Playback input/gameplay for debugging |
| [Hot reload shaders](hot_reload_shaders.c) | 2D/3D | Change shaders without restart |
| [Logging system](logging_system.c) | 2D/3D | Write info/warnings/errors |

## Saving and data formats

| Technique | 2D/3D | Description |
|---|---|---|
| [Save game system](save_game_system.c) | 2D/3D | Save progression |
| [Checkpoint system](checkpoint_system.c) | 2D/3D | Checkpoint progression |
| [Binary serialization](binary_serialization.c) | 2D/3D | Fast/compact storage |
| [JSON serialization](json_serialization.c) | 2D/3D | Human-readable data format |
| [Versioned save files](versioned_save_files.c) | 2D/3D | Old saves remain readable |
| [Autosave](autosave.c) | 2D/3D | Automatic saving |
| [Chunk save format](chunk_save_format.c) | 2D/3D | Save world chunks separately |
