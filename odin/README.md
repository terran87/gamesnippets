# Game engine snippets (Odin)

Minimal **Odin** examples demonstrating the core of common game engine techniques. Each file is 20–60 lines of pseudo-code without full engine setup.

**244 techniques** across **18 categories**.

## How to use

- Open a `.odin` file to see the core logic for one technique
- Look for `// <--` in the code — it marks the key part
- Files are **not** meant to compile as-is; they show the pattern you'd implement in a real engine
- Filenames are `snake_case` and match across folders (e.g. `deferred_rendering.odin`)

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
| [Sprite rendering](sprite_rendering.odin) | 2D | Draw 2D images, characters, UI, tiles, effects |
| [Tilemap rendering](tilemap_rendering.odin) | 2D | Grid world with tiles (Terraria, Zelda, Stardew) |
| [Pixel art rendering](pixel_art_rendering.odin) | 2D | Preserves crisp pixels without blur |
| [Isometric rendering](isometric_rendering.odin) | 2D/3D | Angled camera view — city builders, Diablo |
| [Mesh rendering](mesh_rendering.odin) | 3D | Draw 3D models made of vertices and triangles |
| [Forward rendering](forward_rendering.odin) | 3D | Each object is drawn with lighting applied directly |
| [Deferred rendering](deferred_rendering.odin) | 3D | Store in G-buffer, compute lighting afterward |
| [Hybrid rendering](hybrid_rendering.odin) | 3D | Blend of forward and deferred rendering |
| [PBR](pbr.odin) | 3D | Realistic materials with roughness, metallic, albedo, normal maps |
| [Toon / cel shading](toon_cel_shading.odin) | 2D/3D | Cartoon-style graphics |
| [Low-poly shading](low_poly_shading.odin) | 3D | Style where flat surfaces and simple shapes stand out |
| [Billboarding](billboarding.odin) | 3D | 2D sprite that always faces the camera |
| [Skybox / skydome](skybox_skydome.odin) | 3D | Sky surrounding the world |
| [Terrain rendering](terrain_rendering.odin) | 3D | Draw landscapes, mountains, hills, valleys |
| [Water rendering](water_rendering.odin) | 2D/3D | Water with reflection, waves, transparency |
| [Particle rendering](particle_rendering.odin) | 2D/3D | Smoke, fire, dust, sparks, magic |
| [Batch rendering](batch_rendering.odin) | 2D/3D | Batch many draw calls into fewer for better performance |
| [Instancing](instancing.odin) | 2D/3D | Draw many identical objects with one draw call |
| [Render-to-texture](render_to_texture.odin) | 2D/3D | Render to texture instead of directly to screen |
| [Post-processing](post_processing.odin) | 2D/3D | Bloom, blur, vignette, color grading after rendering |
| [HDR rendering](hdr_rendering.odin) | 3D | Brightness above 0–1 range, enables better bloom and lighting |
| [Tone mapping](tone_mapping.odin) | 3D | Converts HDR to standard display image |
| [Gamma correction](gamma_correction.odin) | 2D/3D | Correct light and color display |
| [Text rendering](text_rendering.odin) | 2D/3D | Draw text, menus, debug info |
| [UI rendering](ui_rendering.odin) | 2D | Buttons, menus, HUD, inventory |

## Anti-aliasing and visual effects

| Technique | 2D/3D | Description |
|---|---|---|
| [MSAA](msaa.odin) | 3D | Classic anti-aliasing on geometry |
| [FXAA](fxaa.odin) | 2D/3D | Fast screen-space anti-aliasing |
| [TAA](taa.odin) | 3D | Temporal anti-aliasing — uses previous frames |
| [Motion blur](motion_blur.odin) | 3D | Motion blur |
| [Depth of field](depth_of_field.odin) | 3D | Camera focus, blurry background |
| [Bloom](bloom.odin) | 2D/3D | Bright lights glow |
| [Ambient occlusion / SSAO](ambient_occlusion_ssao.odin) | 3D | Darker contact areas, adds depth |
| [SSR](ssr.odin) | 3D | Screen Space Reflections |
| [Volumetric lighting](volumetric_lighting.odin) | 3D | Light rays through fog/smoke |
| [Fog](fog.odin) | 2D/3D | Fog, atmosphere, hides draw distance |
| [Decals](decals.odin) | 3D | Bullet holes, blood, marks on walls and floors |

## Lighting and shadows

| Technique | 2D/3D | Description |
|---|---|---|
| [Directional light](directional_light.odin) | 2D/3D | Sunlight / directional light |
| [Point light](point_light.odin) | 2D/3D | Light from a single point |
| [Spot light](spot_light.odin) | 2D/3D | Flashlight / spotlight |
| [Normal mapping](normal_mapping.odin) | 3D | Fake surface detail in lighting without extra geometry |
| [Parallax mapping](parallax_mapping.odin) | 3D | Illusion of depth in materials |
| [Displacement mapping](displacement_mapping.odin) | 3D | Displaces actual geometry based on texture |
| [Shadow mapping](shadow_mapping.odin) | 3D | Shadows from lights |
| [Cascaded shadow maps](cascaded_shadow_maps.odin) | 3D | Better shadows over long distances |
| [Baked lighting](baked_lighting.odin) | 2D/3D | Lighting computed in advance |
| [Dynamic lighting](dynamic_lighting.odin) | 2D/3D | Lighting computed in real time |
| [Light probes](light_probes.odin) | 3D | Stored indirect light at points in the world |
| [Reflection probes](reflection_probes.odin) | 3D | Stored reflections for glossy materials |
| [Global illumination](global_illumination.odin) | 3D | Indirect light bouncing between surfaces |
| [Clustered / tiled lighting](clustered_tiled_lighting.odin) | 3D | Efficient handling of many lights |
| [Ray tracing](ray_tracing.odin) | 3D | Ray tracing for realistic light, shadows, reflection |
| [Path tracing](path_tracing.odin) | 3D | More realistic, more expensive lighting |

## Culling and visibility

| Technique | 2D/3D | Description |
|---|---|---|
| [Frustum culling](frustum_culling.odin) | 2D/3D | Do not draw objects outside the camera view |
| [Backface culling](backface_culling.odin) | 3D | Do not draw the back side of triangles |
| [Occlusion culling](occlusion_culling.odin) | 3D | Do not draw objects hidden behind others |
| [Hi-Z occlusion culling](hi_z_occlusion_culling.odin) | 3D | Depth buffer mipmaps for fast occlusion |
| [GPU culling](gpu_culling.odin) | 3D | GPU decides what to draw |
| [Distance culling](distance_culling.odin) | 2D/3D | Do not draw things that are too far away |
| [Chunk culling](chunk_culling.odin) | 2D/3D | Draw only visible chunks |
| [Tile culling](tile_culling.odin) | 2D | Draw only tiles on screen |
| [Portal culling](portal_culling.odin) | 3D | Draw only what is visible through doors/portals |
| [PVS](pvs.odin) | 3D | Precomputed list of what may be visible |
| [Quadtree culling](quadtree_culling.odin) | 2D/3D | Space partitioned into 4 parts, used in 2D |
| [Octree culling](octree_culling.odin) | 3D | Space partitioned into 8 parts, used in 3D |
| [BVH culling](bvh_culling.odin) | 2D/3D | Bounding Volume Hierarchy for fast visibility queries |
| [AABB culling](aabb_culling.odin) | 2D/3D | Axis-Aligned Bounding Box test |

## Mesh and geometry

| Technique | 2D/3D | Description |
|---|---|---|
| [Index buffers](index_buffers.odin) | 2D/3D | Reuses vertices to save memory |
| [Vertex buffers](vertex_buffers.odin) | 2D/3D | Stores vertex data on the GPU |
| [Greedy meshing](greedy_meshing.odin) | 2D/3D | Merges adjacent faces into larger quads — voxel games |
| [Culled meshing](culled_meshing.odin) | 3D | Builds mesh only for visible voxel faces |
| [Marching cubes](marching_cubes.odin) | 3D | Builds smooth meshes from voxel/density data |
| [Dual contouring](dual_contouring.odin) | 3D | Voxel to mesh with sharper edges |
| [LOD](lod.odin) | 2D/3D | Use simpler models far away |
| [Impostors](impostors.odin) | 3D | Distant objects replaced with 2D images |
| [Mesh simplification](mesh_simplification.odin) | 3D | Reduces triangle count |
| [Meshlet rendering](meshlet_rendering.odin) | 3D | Splits mesh into small groups for modern GPU pipelines |
| [Tessellation](tessellation.odin) | 3D | GPU subdivides surfaces into more geometry |
| [Heightmap terrain](heightmap_terrain.odin) | 3D | Terrain based on a 2D heightmap |
| [Procedural mesh generation](procedural_mesh_generation.odin) | 2D/3D | Generate mesh with code |
| [SDF](sdf.odin) | 2D/3D | Shape defined as distance to surface |
| [CSG](csg.odin) | 3D | Combine/subtract shapes, e.g. digging tunnels |
| [UV unwrapping](uv_unwrapping.odin) | 3D | Texture coordinates on mesh |
| [Atlas packing](atlas_packing.odin) | 2D/3D | Pack many textures into one atlas |

## Animation

| Technique | 2D/3D | Description |
|---|---|---|
| [Sprite animation](sprite_animation.odin) | 2D | Cycles frames in a spritesheet |
| [Skeletal animation](skeletal_animation.odin) | 2D/3D | Bones/skeleton drive mesh or sprite |
| [GPU skinning](gpu_skinning.odin) | 3D | Skeleton animation on the GPU |
| [Morph targets / blend shapes](morph_targets_blend_shapes.odin) | 3D | Facial expressions, shape morphing |
| [Keyframe animation](keyframe_animation.odin) | 2D/3D | Animation between stored poses |
| [Animation blending](animation_blending.odin) | 2D/3D | Blend walk/run/idle |
| [Blend tree](blend_tree.odin) | 2D/3D | System for blending many animations |
| [Additive animation](additive_animation.odin) | 2D/3D | Layers one animation on top of another |
| [Inverse kinematics (IK)](inverse_kinematics_ik.odin) | 2D/3D | Make hand/foot reach a target |
| [Foot IK](foot_ik.odin) | 3D | Feet conform to the ground |
| [Root motion](root_motion.odin) | 3D | Animation moves the character |
| [Ragdoll blending](ragdoll_blending.odin) | 3D | Transition from animation to physics |
| [Procedural animation](procedural_animation.odin) | 2D/3D | Animation generated with code |

## Collision and physics

| Technique | 2D/3D | Description |
|---|---|---|
| [AABB collision](aabb_collision.odin) | 2D/3D | Simple box collision without rotation |
| [OBB collision](obb_collision.odin) | 2D/3D | Box collision with rotation |
| [Sphere collision](sphere_collision.odin) | 3D | Simple sphere collision |
| [Capsule collision](capsule_collision.odin) | 3D | Common for player characters |
| [Triangle mesh collision](triangle_mesh_collision.odin) | 3D | Collision against detailed mesh |
| [Raycasting](raycasting.odin) | 2D/3D | Cast a line and check what it hits |
| [Broad phase](broad_phase.odin) | 2D/3D | Broad collision check to find possible hits |
| [Narrow phase](narrow_phase.odin) | 2D/3D | Precise collision check |
| [SAT](sat.odin) | 2D/3D | Separating Axis Theorem — collision between convex shapes |
| [GJK](gjk.odin) | 3D | Advanced collision between convex shapes |
| [Impulse resolution](impulse_resolution.odin) | 2D/3D | Response after collision |
| [Rigid body physics](rigid_body_physics.odin) | 2D/3D | Rigid objects with mass, force, velocity |
| [Soft body physics](soft_body_physics.odin) | 2D/3D | Soft/deformable objects |
| [Ragdoll physics](ragdoll_physics.odin) | 3D | Body parts connected with joints |
| [Verlet integration](verlet_integration.odin) | 2D/3D | Simple physics, good for ropes and cloth |
| [Semi-implicit Euler](semi_implicit_euler.odin) | 2D/3D | Common integration in game physics |
| [CCD](ccd.odin) | 2D/3D | Continuous collision detection — prevents fast objects tunneling through walls |
| [Character controller](character_controller.odin) | 2D/3D | Player movement without full rigid body |
| [Trigger volumes](trigger_volumes.odin) | 2D/3D | Areas that trigger events without physical blocking |

## Camera and input

| Technique | 2D/3D | Description |
|---|---|---|
| [Game loop](game_loop.odin) | 2D/3D | Main loop: input → update → render |
| [Fixed timestep](fixed_timestep.odin) | 2D/3D | Stable physics independent of FPS |
| [Delta time](delta_time.odin) | 2D/3D | Makes movement consistent on fast/slow PCs |
| [Input mapping](input_mapping.odin) | 2D/3D | Binds actions to keys/buttons |
| [Orthographic camera](orthographic_camera.odin) | 2D/3D | No perspective — 2D/isometric |
| [Perspective camera](perspective_camera.odin) | 3D | Standard 3D camera |
| [First-person camera](first_person_camera.odin) | 3D | FPS camera |
| [Third-person camera](third_person_camera.odin) | 3D | Camera behind the player |
| [Orbit camera](orbit_camera.odin) | 3D | Camera orbits an object |
| [Free-fly camera](free_fly_camera.odin) | 3D | Debug/free-fly camera |
| [Mouse look](mouse_look.odin) | 3D | Camera controlled with mouse |
| [Camera smoothing](camera_smoothing.odin) | 2D/3D | Smoother camera movement |
| [Camera shake](camera_shake.odin) | 2D/3D | Explosions, impacts, effects |
| [Camera collision](camera_collision.odin) | 3D | Prevents camera clipping through walls |
| [Ray picking](ray_picking.odin) | 3D | Mouse click becomes a ray into the 3D world |
| [Screen-to-world](screen_to_world.odin) | 2D/3D | Converts mouse position to world coordinates |

## AI and gameplay

| Technique | 2D/3D | Description |
|---|---|---|
| [FSM](fsm.odin) | 2D/3D | Finite State Machine — idle, chase, attack, flee |
| [Behavior tree](behavior_tree.odin) | 2D/3D | More advanced AI logic |
| [Utility AI](utility_ai.odin) | 2D/3D | AI picks actions based on utility/score |
| [GOAP](goap.odin) | 2D/3D | Goal Oriented Action Planning |
| [Navmesh](navmesh.odin) | 3D | AI finds paths on walkable surfaces |
| [A*](a_star.odin) | 2D/3D | Classic pathfinding |
| [Flow fields](flow_fields.odin) | 2D/3D | Many units move toward the same goal |
| [Steering behaviors](steering_behaviors.odin) | 2D/3D | Seek, flee, arrive, wander, flocking |
| [Flocking / Boids](flocking_boids.odin) | 2D/3D | Flocking behavior for birds, fish, units |
| [Line of sight](line_of_sight.odin) | 2D/3D | AI checks whether it has clear line of sight |
| [Influence maps](influence_maps.odin) | 2D/3D | Maps of threat, control, resources |
| [Blackboard system](blackboard_system.odin) | 2D/3D | Shared memory for AI agents |
| [Spawn system](spawn_system.odin) | 2D/3D | Controls where/when enemies spawn |
| [Director system](director_system.odin) | 2D/3D | Adjusts difficulty dynamically |

## World and streaming

| Technique | 2D/3D | Description |
|---|---|---|
| [Chunking](chunking.odin) | 2D/3D | Split the world into chunks |
| [World streaming](world_streaming.odin) | 2D/3D | Load/unload world as the player moves |
| [Async loading](async_loading.odin) | 2D/3D | Load assets without stopping the game |
| [Floating origin](floating_origin.odin) | 3D | Rebases world around player — avoids float precision issues |
| [Scene graph](scene_graph.odin) | 2D/3D | Hierarchy of objects with parent/child |
| [Spatial hash](spatial_hash.odin) | 2D/3D | Divides world into cells for fast queries |
| [Octree](octree.odin) | 3D | 8-way space partition for 3D worlds |
| [Quadtree](quadtree.odin) | 2D | 4-way space partition for 2D worlds |
| [Terrain clipmaps](terrain_clipmaps.odin) | 3D | Efficient terrain around the camera |
| [Virtual texturing](virtual_texturing.odin) | 3D | Streams texture tiles on demand |
| [Asset hot-reloading](asset_hot_reloading.odin) | 2D/3D | Change shader/texture/model while the game runs |

## Procedural generation

| Technique | 2D/3D | Description |
|---|---|---|
| [Seeded random](seeded_random.odin) | 2D/3D | Same seed produces the same world |
| [Perlin / Simplex noise](perlin_simplex_noise.odin) | 2D/3D | Smooth random patterns for terrain and textures |
| [Fractal noise (FBM)](fractal_noise_fbm.odin) | 2D/3D | Multiple noise layers for more natural variation |
| [Domain warping](domain_warping.odin) | 2D/3D | Warps noise for more organic shapes |
| [Voronoi noise](voronoi_noise.odin) | 2D/3D | Cell-like patterns, biomes, rock |
| [Cellular automata](cellular_automata.odin) | 2D/3D | Caves, caverns, organic structure |
| [Wave Function Collapse](wave_function_collapse.odin) | 2D/3D | Generates patterns based on neighbor rules |
| [L-systems](l_systems.odin) | 2D/3D | Trees, plants, branch structure |
| [Biome generation](biome_generation.odin) | 2D/3D | Grass, desert, snow, mountains |
| [Hydraulic erosion](hydraulic_erosion.odin) | 3D | Water shapes terrain realistically |
| [Poisson disk sampling](poisson_disk_sampling.odin) | 2D/3D | Places objects at even spacing |
| [Scatter system](scatter_system.odin) | 2D/3D | Places trees, rocks, grass |

## Engine architecture

| Technique | 2D/3D | Description |
|---|---|---|
| [ECS](ecs.odin) | 2D/3D | Entity Component System — highly flexible |
| [GameObject + Component](gameobject_component.odin) | 2D/3D | Unity-like object model |
| [Object pooling](object_pooling.odin) | 2D/3D | Reuse objects instead of allocate/delete |
| [Event system](event_system.odin) | 2D/3D | Objects send and receive events |
| [Message bus](message_bus.odin) | 2D/3D | Global communication between systems |
| [Resource manager](resource_manager.odin) | 2D/3D | Loads and owns assets |
| [Handle system](handle_system.odin) | 2D/3D | Safe references to resources/objects |
| [Serialization](serialization.odin) | 2D/3D | Save/load data to file |
| [Job system](job_system.odin) | 2D/3D | Run work in parallel across CPU cores |
| [Task graph](task_graph.odin) | 2D/3D | Dependencies between jobs |
| [Render graph](render_graph.odin) | 3D | Modern system for render passes and resources |
| [Command buffer](command_buffer.odin) | 2D/3D | Records render commands before execution |
| [Double buffering](double_buffering.odin) | 2D/3D | Two buffers for safe update/draw |
| [Memory arenas](memory_arenas.odin) | 2D/3D | Fast specialized memory management |
| [Frame allocator](frame_allocator.odin) | 2D/3D | Temporary memory reset each frame |
| [Dependency injection](dependency_injection.odin) | 2D/3D | Cleaner way to provide system dependencies |
| [Plugin system](plugin_system.odin) | 2D/3D | Extend the engine with modules |

## UI and editor

| Technique | 2D/3D | Description |
|---|---|---|
| [Immediate mode UI](immediate_mode_ui.odin) | 2D | Debug/editor UI, e.g. Dear ImGui |
| [Retained mode UI](retained_mode_ui.odin) | 2D | UI elements persist over time |
| [Nine-slice scaling](nine_slice_scaling.odin) | 2D | Scalable UI panels without ugly corners |
| [SDF fonts](sdf_fonts.odin) | 2D/3D | Sharp text at any size |
| [HUD system](hud_system.odin) | 2D | Health, ammo, minimap |
| [Inventory UI](inventory_ui.odin) | 2D | Slots, drag/drop |
| [Menu stack](menu_stack.odin) | 2D | Pause menu, settings, popups |
| [Editor gizmos](editor_gizmos.odin) | 2D/3D | Move/rotate/scale objects in the editor |
| [Inspector panel](inspector_panel.odin) | 2D | View and edit component values |
| [Scene view](scene_view.odin) | 3D | Editor camera in the world |
| [Play mode](play_mode.odin) | 2D/3D | Run the game inside the editor |

## Audio

| Technique | 2D/3D | Description |
|---|---|---|
| [2D audio](audio_2d.odin) | 2D/3D | UI sounds, music, global sounds |
| [3D positional audio](audio_3d_positional.odin) | 3D | Sound from a position in the world |
| [Audio attenuation](audio_attenuation.odin) | 3D | Sound gets quieter with distance |
| [Reverb zones](reverb_zones.odin) | 3D | Reverb in different areas |
| [Occlusion audio](occlusion_audio.odin) | 3D | Sound muffled behind walls |
| [Audio mixer](audio_mixer.odin) | 2D/3D | Volume groups: music, SFX, dialogue |
| [Dynamic music](dynamic_music.odin) | 2D/3D | Music changes based on gameplay |
| [Sound pooling](sound_pooling.odin) | 2D/3D | Reuse sound sources for performance |
| [Streaming music](streaming_music.odin) | 2D/3D | Music streamed from disk |

## Networking

| Technique | 2D/3D | Description |
|---|---|---|
| [Client-server](client_server.odin) | 2D/3D | Server is the source of truth |
| [Client prediction](client_prediction.odin) | 2D/3D | Client predicts movement before server responds |
| [Server reconciliation](server_reconciliation.odin) | 2D/3D | Client corrected after server data arrives |
| [Interpolation](interpolation.odin) | 2D/3D | Smooths other players' movement |
| [Extrapolation](extrapolation.odin) | 2D/3D | Predicts continued movement when packets are missing |
| [Lag compensation](lag_compensation.odin) | 2D/3D | Hits based on what the shooter saw when firing |
| [Rollback netcode](rollback_netcode.odin) | 2D/3D | Rewinds and resimulates — fighting games |
| [Delta compression](delta_compression.odin) | 2D/3D | Sends only state changes |
| [Interest management](interest_management.odin) | 2D/3D | Sends only relevant objects to each player |
| [RPC system](rpc_system.odin) | 2D/3D | Call functions over the network |
| [Snapshot replication](snapshot_replication.odin) | 2D/3D | Server sends state snapshots |

## Math and transforms

| Technique | 2D/3D | Description |
|---|---|---|
| [Model/View/Projection](model_view_projection.odin) | 3D | Transform chain from object to screen |
| [Quaternions](quaternions.odin) | 3D | Rotation without gimbal lock |
| [Euler angles](euler_angles.odin) | 3D | Pitch/yaw/roll — simple but can gimbal lock |
| [Lerp / Slerp](lerp_slerp.odin) | 2D/3D | Smooth transitions for position and rotation |
| [Dot product](dot_product.odin) | 2D/3D | Angle, lighting, whether things point the same way |
| [Cross product](cross_product.odin) | 3D | Find normal or side vector |
| [Bezier curves / splines](bezier_curves_splines.odin) | 2D/3D | Curves for animation, camera, paths |
| [Barycentric coordinates](barycentric_coordinates.odin) | 3D | Point inside triangle, terrain height |
| [Ray-triangle intersection](ray_triangle_intersection.odin) | 3D | Picking and collision |
| [Frustum planes](frustum_planes.odin) | 3D | Used in frustum culling |
| [Noise functions](noise_functions.odin) | 2D/3D | Terrain, textures, procedural generation |

## Debugging and profiling

| Technique | 2D/3D | Description |
|---|---|---|
| [Debug draw](debug_draw.odin) | 2D/3D | Draw lines, boxes, collision, navmesh |
| [Wireframe mode](wireframe_mode.odin) | 3D | See mesh structure |
| [Frame time graph](frame_time_graph.odin) | 2D/3D | Shows ms per frame |
| [GPU timing queries](gpu_timing_queries.odin) | 2D/3D | Measures GPU passes |
| [RenderDoc](renderdoc.odin) | 2D/3D | Debug GPU and rendering |
| [CVar system](cvar_system.odin) | 2D/3D | Console variables for runtime tuning |
| [Assert system](assert_system.odin) | 2D/3D | Stops on invalid states |
| [Replay system](replay_system.odin) | 2D/3D | Playback input/gameplay for debugging |
| [Hot reload shaders](hot_reload_shaders.odin) | 2D/3D | Change shaders without restart |
| [Logging system](logging_system.odin) | 2D/3D | Write info/warnings/errors |

## Saving and data formats

| Technique | 2D/3D | Description |
|---|---|---|
| [Save game system](save_game_system.odin) | 2D/3D | Save progression |
| [Checkpoint system](checkpoint_system.odin) | 2D/3D | Checkpoint progression |
| [Binary serialization](binary_serialization.odin) | 2D/3D | Fast/compact storage |
| [JSON serialization](json_serialization.odin) | 2D/3D | Human-readable data format |
| [Versioned save files](versioned_save_files.odin) | 2D/3D | Old saves remain readable |
| [Autosave](autosave.odin) | 2D/3D | Automatic saving |
| [Chunk save format](chunk_save_format.odin) | 2D/3D | Save world chunks separately |
