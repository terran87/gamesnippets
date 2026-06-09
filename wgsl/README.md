# Game engine snippets (WGSL)

Minimal **WGSL** shader examples demonstrating the core of common game engine techniques. Each file is 20–60 lines of pseudo-code without full engine setup.

**244 techniques** across **18 categories**.

## How to use

- Open a `.wgsl` file to see the core logic for one technique
- Look for `// <--` in the code — it marks the key part
- Files are **not** meant to compile as-is; they show the pattern you'd implement in a real engine
- Filenames are `snake_case` and match across folders (e.g. `deferred_rendering.wgsl`)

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
| [Sprite rendering](sprite_rendering.wgsl) | 2D | Draw 2D images, characters, UI, tiles, effects |
| [Tilemap rendering](tilemap_rendering.wgsl) | 2D | Grid world with tiles (Terraria, Zelda, Stardew) |
| [Pixel art rendering](pixel_art_rendering.wgsl) | 2D | Preserves crisp pixels without blur |
| [Isometric rendering](isometric_rendering.wgsl) | 2D/3D | Angled camera view — city builders, Diablo |
| [Mesh rendering](mesh_rendering.wgsl) | 3D | Draw 3D models made of vertices and triangles |
| [Forward rendering](forward_rendering.wgsl) | 3D | Each object is drawn with lighting applied directly |
| [Deferred rendering](deferred_rendering.wgsl) | 3D | Store in G-buffer, compute lighting afterward |
| [Hybrid rendering](hybrid_rendering.wgsl) | 3D | Blend of forward and deferred rendering |
| [PBR](pbr.wgsl) | 3D | Realistic materials with roughness, metallic, albedo, normal maps |
| [Toon / cel shading](toon_cel_shading.wgsl) | 2D/3D | Cartoon-style graphics |
| [Low-poly shading](low_poly_shading.wgsl) | 3D | Style where flat surfaces and simple shapes stand out |
| [Billboarding](billboarding.wgsl) | 3D | 2D sprite that always faces the camera |
| [Skybox / skydome](skybox_skydome.wgsl) | 3D | Sky surrounding the world |
| [Terrain rendering](terrain_rendering.wgsl) | 3D | Draw landscapes, mountains, hills, valleys |
| [Water rendering](water_rendering.wgsl) | 2D/3D | Water with reflection, waves, transparency |
| [Particle rendering](particle_rendering.wgsl) | 2D/3D | Smoke, fire, dust, sparks, magic |
| [Batch rendering](batch_rendering.wgsl) | 2D/3D | Batch many draw calls into fewer for better performance |
| [Instancing](instancing.wgsl) | 2D/3D | Draw many identical objects with one draw call |
| [Render-to-texture](render_to_texture.wgsl) | 2D/3D | Render to texture instead of directly to screen |
| [Post-processing](post_processing.wgsl) | 2D/3D | Bloom, blur, vignette, color grading after rendering |
| [HDR rendering](hdr_rendering.wgsl) | 3D | Brightness above 0–1 range, enables better bloom and lighting |
| [Tone mapping](tone_mapping.wgsl) | 3D | Converts HDR to standard display image |
| [Gamma correction](gamma_correction.wgsl) | 2D/3D | Correct light and color display |
| [Text rendering](text_rendering.wgsl) | 2D/3D | Draw text, menus, debug info |
| [UI rendering](ui_rendering.wgsl) | 2D | Buttons, menus, HUD, inventory |

## Anti-aliasing and visual effects

| Technique | 2D/3D | Description |
|---|---|---|
| [MSAA](msaa.wgsl) | 3D | Classic anti-aliasing on geometry |
| [FXAA](fxaa.wgsl) | 2D/3D | Fast screen-space anti-aliasing |
| [TAA](taa.wgsl) | 3D | Temporal anti-aliasing — uses previous frames |
| [Motion blur](motion_blur.wgsl) | 3D | Motion blur |
| [Depth of field](depth_of_field.wgsl) | 3D | Camera focus, blurry background |
| [Bloom](bloom.wgsl) | 2D/3D | Bright lights glow |
| [Ambient occlusion / SSAO](ambient_occlusion_ssao.wgsl) | 3D | Darker contact areas, adds depth |
| [SSR](ssr.wgsl) | 3D | Screen Space Reflections |
| [Volumetric lighting](volumetric_lighting.wgsl) | 3D | Light rays through fog/smoke |
| [Fog](fog.wgsl) | 2D/3D | Fog, atmosphere, hides draw distance |
| [Decals](decals.wgsl) | 3D | Bullet holes, blood, marks on walls and floors |

## Lighting and shadows

| Technique | 2D/3D | Description |
|---|---|---|
| [Directional light](directional_light.wgsl) | 2D/3D | Sunlight / directional light |
| [Point light](point_light.wgsl) | 2D/3D | Light from a single point |
| [Spot light](spot_light.wgsl) | 2D/3D | Flashlight / spotlight |
| [Normal mapping](normal_mapping.wgsl) | 3D | Fake surface detail in lighting without extra geometry |
| [Parallax mapping](parallax_mapping.wgsl) | 3D | Illusion of depth in materials |
| [Displacement mapping](displacement_mapping.wgsl) | 3D | Displaces actual geometry based on texture |
| [Shadow mapping](shadow_mapping.wgsl) | 3D | Shadows from lights |
| [Cascaded shadow maps](cascaded_shadow_maps.wgsl) | 3D | Better shadows over long distances |
| [Baked lighting](baked_lighting.wgsl) | 2D/3D | Lighting computed in advance |
| [Dynamic lighting](dynamic_lighting.wgsl) | 2D/3D | Lighting computed in real time |
| [Light probes](light_probes.wgsl) | 3D | Stored indirect light at points in the world |
| [Reflection probes](reflection_probes.wgsl) | 3D | Stored reflections for glossy materials |
| [Global illumination](global_illumination.wgsl) | 3D | Indirect light bouncing between surfaces |
| [Clustered / tiled lighting](clustered_tiled_lighting.wgsl) | 3D | Efficient handling of many lights |
| [Ray tracing](ray_tracing.wgsl) | 3D | Ray tracing for realistic light, shadows, reflection |
| [Path tracing](path_tracing.wgsl) | 3D | More realistic, more expensive lighting |

## Culling and visibility

| Technique | 2D/3D | Description |
|---|---|---|
| [Frustum culling](frustum_culling.wgsl) | 2D/3D | Do not draw objects outside the camera view |
| [Backface culling](backface_culling.wgsl) | 3D | Do not draw the back side of triangles |
| [Occlusion culling](occlusion_culling.wgsl) | 3D | Do not draw objects hidden behind others |
| [Hi-Z occlusion culling](hi_z_occlusion_culling.wgsl) | 3D | Depth buffer mipmaps for fast occlusion |
| [GPU culling](gpu_culling.wgsl) | 3D | GPU decides what to draw |
| [Distance culling](distance_culling.wgsl) | 2D/3D | Do not draw things that are too far away |
| [Chunk culling](chunk_culling.wgsl) | 2D/3D | Draw only visible chunks |
| [Tile culling](tile_culling.wgsl) | 2D | Draw only tiles on screen |
| [Portal culling](portal_culling.wgsl) | 3D | Draw only what is visible through doors/portals |
| [PVS](pvs.wgsl) | 3D | Precomputed list of what may be visible |
| [Quadtree culling](quadtree_culling.wgsl) | 2D/3D | Space partitioned into 4 parts, used in 2D |
| [Octree culling](octree_culling.wgsl) | 3D | Space partitioned into 8 parts, used in 3D |
| [BVH culling](bvh_culling.wgsl) | 2D/3D | Bounding Volume Hierarchy for fast visibility queries |
| [AABB culling](aabb_culling.wgsl) | 2D/3D | Axis-Aligned Bounding Box test |

## Mesh and geometry

| Technique | 2D/3D | Description |
|---|---|---|
| [Index buffers](index_buffers.wgsl) | 2D/3D | Reuses vertices to save memory |
| [Vertex buffers](vertex_buffers.wgsl) | 2D/3D | Stores vertex data on the GPU |
| [Greedy meshing](greedy_meshing.wgsl) | 2D/3D | Merges adjacent faces into larger quads — voxel games |
| [Culled meshing](culled_meshing.wgsl) | 3D | Builds mesh only for visible voxel faces |
| [Marching cubes](marching_cubes.wgsl) | 3D | Builds smooth meshes from voxel/density data |
| [Dual contouring](dual_contouring.wgsl) | 3D | Voxel to mesh with sharper edges |
| [LOD](lod.wgsl) | 2D/3D | Use simpler models far away |
| [Impostors](impostors.wgsl) | 3D | Distant objects replaced with 2D images |
| [Mesh simplification](mesh_simplification.wgsl) | 3D | Reduces triangle count |
| [Meshlet rendering](meshlet_rendering.wgsl) | 3D | Splits mesh into small groups for modern GPU pipelines |
| [Tessellation](tessellation.wgsl) | 3D | GPU subdivides surfaces into more geometry |
| [Heightmap terrain](heightmap_terrain.wgsl) | 3D | Terrain based on a 2D heightmap |
| [Procedural mesh generation](procedural_mesh_generation.wgsl) | 2D/3D | Generate mesh with code |
| [SDF](sdf.wgsl) | 2D/3D | Shape defined as distance to surface |
| [CSG](csg.wgsl) | 3D | Combine/subtract shapes, e.g. digging tunnels |
| [UV unwrapping](uv_unwrapping.wgsl) | 3D | Texture coordinates on mesh |
| [Atlas packing](atlas_packing.wgsl) | 2D/3D | Pack many textures into one atlas |

## Animation

| Technique | 2D/3D | Description |
|---|---|---|
| [Sprite animation](sprite_animation.wgsl) | 2D | Cycles frames in a spritesheet |
| [Skeletal animation](skeletal_animation.wgsl) | 2D/3D | Bones/skeleton drive mesh or sprite |
| [GPU skinning](gpu_skinning.wgsl) | 3D | Skeleton animation on the GPU |
| [Morph targets / blend shapes](morph_targets_blend_shapes.wgsl) | 3D | Facial expressions, shape morphing |
| [Keyframe animation](keyframe_animation.wgsl) | 2D/3D | Animation between stored poses |
| [Animation blending](animation_blending.wgsl) | 2D/3D | Blend walk/run/idle |
| [Blend tree](blend_tree.wgsl) | 2D/3D | System for blending many animations |
| [Additive animation](additive_animation.wgsl) | 2D/3D | Layers one animation on top of another |
| [Inverse kinematics (IK)](inverse_kinematics_ik.wgsl) | 2D/3D | Make hand/foot reach a target |
| [Foot IK](foot_ik.wgsl) | 3D | Feet conform to the ground |
| [Root motion](root_motion.wgsl) | 3D | Animation moves the character |
| [Ragdoll blending](ragdoll_blending.wgsl) | 3D | Transition from animation to physics |
| [Procedural animation](procedural_animation.wgsl) | 2D/3D | Animation generated with code |

## Collision and physics

| Technique | 2D/3D | Description |
|---|---|---|
| [AABB collision](aabb_collision.wgsl) | 2D/3D | Simple box collision without rotation |
| [OBB collision](obb_collision.wgsl) | 2D/3D | Box collision with rotation |
| [Sphere collision](sphere_collision.wgsl) | 3D | Simple sphere collision |
| [Capsule collision](capsule_collision.wgsl) | 3D | Common for player characters |
| [Triangle mesh collision](triangle_mesh_collision.wgsl) | 3D | Collision against detailed mesh |
| [Raycasting](raycasting.wgsl) | 2D/3D | Cast a line and check what it hits |
| [Broad phase](broad_phase.wgsl) | 2D/3D | Broad collision check to find possible hits |
| [Narrow phase](narrow_phase.wgsl) | 2D/3D | Precise collision check |
| [SAT](sat.wgsl) | 2D/3D | Separating Axis Theorem — collision between convex shapes |
| [GJK](gjk.wgsl) | 3D | Advanced collision between convex shapes |
| [Impulse resolution](impulse_resolution.wgsl) | 2D/3D | Response after collision |
| [Rigid body physics](rigid_body_physics.wgsl) | 2D/3D | Rigid objects with mass, force, velocity |
| [Soft body physics](soft_body_physics.wgsl) | 2D/3D | Soft/deformable objects |
| [Ragdoll physics](ragdoll_physics.wgsl) | 3D | Body parts connected with joints |
| [Verlet integration](verlet_integration.wgsl) | 2D/3D | Simple physics, good for ropes and cloth |
| [Semi-implicit Euler](semi_implicit_euler.wgsl) | 2D/3D | Common integration in game physics |
| [CCD](ccd.wgsl) | 2D/3D | Continuous collision detection — prevents fast objects tunneling through walls |
| [Character controller](character_controller.wgsl) | 2D/3D | Player movement without full rigid body |
| [Trigger volumes](trigger_volumes.wgsl) | 2D/3D | Areas that trigger events without physical blocking |

## Camera and input

| Technique | 2D/3D | Description |
|---|---|---|
| [Game loop](game_loop.wgsl) | 2D/3D | Main loop: input → update → render |
| [Fixed timestep](fixed_timestep.wgsl) | 2D/3D | Stable physics independent of FPS |
| [Delta time](delta_time.wgsl) | 2D/3D | Makes movement consistent on fast/slow PCs |
| [Input mapping](input_mapping.wgsl) | 2D/3D | Binds actions to keys/buttons |
| [Orthographic camera](orthographic_camera.wgsl) | 2D/3D | No perspective — 2D/isometric |
| [Perspective camera](perspective_camera.wgsl) | 3D | Standard 3D camera |
| [First-person camera](first_person_camera.wgsl) | 3D | FPS camera |
| [Third-person camera](third_person_camera.wgsl) | 3D | Camera behind the player |
| [Orbit camera](orbit_camera.wgsl) | 3D | Camera orbits an object |
| [Free-fly camera](free_fly_camera.wgsl) | 3D | Debug/free-fly camera |
| [Mouse look](mouse_look.wgsl) | 3D | Camera controlled with mouse |
| [Camera smoothing](camera_smoothing.wgsl) | 2D/3D | Smoother camera movement |
| [Camera shake](camera_shake.wgsl) | 2D/3D | Explosions, impacts, effects |
| [Camera collision](camera_collision.wgsl) | 3D | Prevents camera clipping through walls |
| [Ray picking](ray_picking.wgsl) | 3D | Mouse click becomes a ray into the 3D world |
| [Screen-to-world](screen_to_world.wgsl) | 2D/3D | Converts mouse position to world coordinates |

## AI and gameplay

| Technique | 2D/3D | Description |
|---|---|---|
| [FSM](fsm.wgsl) | 2D/3D | Finite State Machine — idle, chase, attack, flee |
| [Behavior tree](behavior_tree.wgsl) | 2D/3D | More advanced AI logic |
| [Utility AI](utility_ai.wgsl) | 2D/3D | AI picks actions based on utility/score |
| [GOAP](goap.wgsl) | 2D/3D | Goal Oriented Action Planning |
| [Navmesh](navmesh.wgsl) | 3D | AI finds paths on walkable surfaces |
| [A*](a_star.wgsl) | 2D/3D | Classic pathfinding |
| [Flow fields](flow_fields.wgsl) | 2D/3D | Many units move toward the same goal |
| [Steering behaviors](steering_behaviors.wgsl) | 2D/3D | Seek, flee, arrive, wander, flocking |
| [Flocking / Boids](flocking_boids.wgsl) | 2D/3D | Flocking behavior for birds, fish, units |
| [Line of sight](line_of_sight.wgsl) | 2D/3D | AI checks whether it has clear line of sight |
| [Influence maps](influence_maps.wgsl) | 2D/3D | Maps of threat, control, resources |
| [Blackboard system](blackboard_system.wgsl) | 2D/3D | Shared memory for AI agents |
| [Spawn system](spawn_system.wgsl) | 2D/3D | Controls where/when enemies spawn |
| [Director system](director_system.wgsl) | 2D/3D | Adjusts difficulty dynamically |

## World and streaming

| Technique | 2D/3D | Description |
|---|---|---|
| [Chunking](chunking.wgsl) | 2D/3D | Split the world into chunks |
| [World streaming](world_streaming.wgsl) | 2D/3D | Load/unload world as the player moves |
| [Async loading](async_loading.wgsl) | 2D/3D | Load assets without stopping the game |
| [Floating origin](floating_origin.wgsl) | 3D | Rebases world around player — avoids float precision issues |
| [Scene graph](scene_graph.wgsl) | 2D/3D | Hierarchy of objects with parent/child |
| [Spatial hash](spatial_hash.wgsl) | 2D/3D | Divides world into cells for fast queries |
| [Octree](octree.wgsl) | 3D | 8-way space partition for 3D worlds |
| [Quadtree](quadtree.wgsl) | 2D | 4-way space partition for 2D worlds |
| [Terrain clipmaps](terrain_clipmaps.wgsl) | 3D | Efficient terrain around the camera |
| [Virtual texturing](virtual_texturing.wgsl) | 3D | Streams texture tiles on demand |
| [Asset hot-reloading](asset_hot_reloading.wgsl) | 2D/3D | Change shader/texture/model while the game runs |

## Procedural generation

| Technique | 2D/3D | Description |
|---|---|---|
| [Seeded random](seeded_random.wgsl) | 2D/3D | Same seed produces the same world |
| [Perlin / Simplex noise](perlin_simplex_noise.wgsl) | 2D/3D | Smooth random patterns for terrain and textures |
| [Fractal noise (FBM)](fractal_noise_fbm.wgsl) | 2D/3D | Multiple noise layers for more natural variation |
| [Domain warping](domain_warping.wgsl) | 2D/3D | Warps noise for more organic shapes |
| [Voronoi noise](voronoi_noise.wgsl) | 2D/3D | Cell-like patterns, biomes, rock |
| [Cellular automata](cellular_automata.wgsl) | 2D/3D | Caves, caverns, organic structure |
| [Wave Function Collapse](wave_function_collapse.wgsl) | 2D/3D | Generates patterns based on neighbor rules |
| [L-systems](l_systems.wgsl) | 2D/3D | Trees, plants, branch structure |
| [Biome generation](biome_generation.wgsl) | 2D/3D | Grass, desert, snow, mountains |
| [Hydraulic erosion](hydraulic_erosion.wgsl) | 3D | Water shapes terrain realistically |
| [Poisson disk sampling](poisson_disk_sampling.wgsl) | 2D/3D | Places objects at even spacing |
| [Scatter system](scatter_system.wgsl) | 2D/3D | Places trees, rocks, grass |

## Engine architecture

| Technique | 2D/3D | Description |
|---|---|---|
| [ECS](ecs.wgsl) | 2D/3D | Entity Component System — highly flexible |
| [GameObject + Component](gameobject_component.wgsl) | 2D/3D | Unity-like object model |
| [Object pooling](object_pooling.wgsl) | 2D/3D | Reuse objects instead of allocate/delete |
| [Event system](event_system.wgsl) | 2D/3D | Objects send and receive events |
| [Message bus](message_bus.wgsl) | 2D/3D | Global communication between systems |
| [Resource manager](resource_manager.wgsl) | 2D/3D | Loads and owns assets |
| [Handle system](handle_system.wgsl) | 2D/3D | Safe references to resources/objects |
| [Serialization](serialization.wgsl) | 2D/3D | Save/load data to file |
| [Job system](job_system.wgsl) | 2D/3D | Run work in parallel across CPU cores |
| [Task graph](task_graph.wgsl) | 2D/3D | Dependencies between jobs |
| [Render graph](render_graph.wgsl) | 3D | Modern system for render passes and resources |
| [Command buffer](command_buffer.wgsl) | 2D/3D | Records render commands before execution |
| [Double buffering](double_buffering.wgsl) | 2D/3D | Two buffers for safe update/draw |
| [Memory arenas](memory_arenas.wgsl) | 2D/3D | Fast specialized memory management |
| [Frame allocator](frame_allocator.wgsl) | 2D/3D | Temporary memory reset each frame |
| [Dependency injection](dependency_injection.wgsl) | 2D/3D | Cleaner way to provide system dependencies |
| [Plugin system](plugin_system.wgsl) | 2D/3D | Extend the engine with modules |

## UI and editor

| Technique | 2D/3D | Description |
|---|---|---|
| [Immediate mode UI](immediate_mode_ui.wgsl) | 2D | Debug/editor UI, e.g. Dear ImGui |
| [Retained mode UI](retained_mode_ui.wgsl) | 2D | UI elements persist over time |
| [Nine-slice scaling](nine_slice_scaling.wgsl) | 2D | Scalable UI panels without ugly corners |
| [SDF fonts](sdf_fonts.wgsl) | 2D/3D | Sharp text at any size |
| [HUD system](hud_system.wgsl) | 2D | Health, ammo, minimap |
| [Inventory UI](inventory_ui.wgsl) | 2D | Slots, drag/drop |
| [Menu stack](menu_stack.wgsl) | 2D | Pause menu, settings, popups |
| [Editor gizmos](editor_gizmos.wgsl) | 2D/3D | Move/rotate/scale objects in the editor |
| [Inspector panel](inspector_panel.wgsl) | 2D | View and edit component values |
| [Scene view](scene_view.wgsl) | 3D | Editor camera in the world |
| [Play mode](play_mode.wgsl) | 2D/3D | Run the game inside the editor |

## Audio

| Technique | 2D/3D | Description |
|---|---|---|
| [2D audio](audio_2d.wgsl) | 2D/3D | UI sounds, music, global sounds |
| [3D positional audio](audio_3d_positional.wgsl) | 3D | Sound from a position in the world |
| [Audio attenuation](audio_attenuation.wgsl) | 3D | Sound gets quieter with distance |
| [Reverb zones](reverb_zones.wgsl) | 3D | Reverb in different areas |
| [Occlusion audio](occlusion_audio.wgsl) | 3D | Sound muffled behind walls |
| [Audio mixer](audio_mixer.wgsl) | 2D/3D | Volume groups: music, SFX, dialogue |
| [Dynamic music](dynamic_music.wgsl) | 2D/3D | Music changes based on gameplay |
| [Sound pooling](sound_pooling.wgsl) | 2D/3D | Reuse sound sources for performance |
| [Streaming music](streaming_music.wgsl) | 2D/3D | Music streamed from disk |

## Networking

| Technique | 2D/3D | Description |
|---|---|---|
| [Client-server](client_server.wgsl) | 2D/3D | Server is the source of truth |
| [Client prediction](client_prediction.wgsl) | 2D/3D | Client predicts movement before server responds |
| [Server reconciliation](server_reconciliation.wgsl) | 2D/3D | Client corrected after server data arrives |
| [Interpolation](interpolation.wgsl) | 2D/3D | Smooths other players' movement |
| [Extrapolation](extrapolation.wgsl) | 2D/3D | Predicts continued movement when packets are missing |
| [Lag compensation](lag_compensation.wgsl) | 2D/3D | Hits based on what the shooter saw when firing |
| [Rollback netcode](rollback_netcode.wgsl) | 2D/3D | Rewinds and resimulates — fighting games |
| [Delta compression](delta_compression.wgsl) | 2D/3D | Sends only state changes |
| [Interest management](interest_management.wgsl) | 2D/3D | Sends only relevant objects to each player |
| [RPC system](rpc_system.wgsl) | 2D/3D | Call functions over the network |
| [Snapshot replication](snapshot_replication.wgsl) | 2D/3D | Server sends state snapshots |

## Math and transforms

| Technique | 2D/3D | Description |
|---|---|---|
| [Model/View/Projection](model_view_projection.wgsl) | 3D | Transform chain from object to screen |
| [Quaternions](quaternions.wgsl) | 3D | Rotation without gimbal lock |
| [Euler angles](euler_angles.wgsl) | 3D | Pitch/yaw/roll — simple but can gimbal lock |
| [Lerp / Slerp](lerp_slerp.wgsl) | 2D/3D | Smooth transitions for position and rotation |
| [Dot product](dot_product.wgsl) | 2D/3D | Angle, lighting, whether things point the same way |
| [Cross product](cross_product.wgsl) | 3D | Find normal or side vector |
| [Bezier curves / splines](bezier_curves_splines.wgsl) | 2D/3D | Curves for animation, camera, paths |
| [Barycentric coordinates](barycentric_coordinates.wgsl) | 3D | Point inside triangle, terrain height |
| [Ray-triangle intersection](ray_triangle_intersection.wgsl) | 3D | Picking and collision |
| [Frustum planes](frustum_planes.wgsl) | 3D | Used in frustum culling |
| [Noise functions](noise_functions.wgsl) | 2D/3D | Terrain, textures, procedural generation |

## Debugging and profiling

| Technique | 2D/3D | Description |
|---|---|---|
| [Debug draw](debug_draw.wgsl) | 2D/3D | Draw lines, boxes, collision, navmesh |
| [Wireframe mode](wireframe_mode.wgsl) | 3D | See mesh structure |
| [Frame time graph](frame_time_graph.wgsl) | 2D/3D | Shows ms per frame |
| [GPU timing queries](gpu_timing_queries.wgsl) | 2D/3D | Measures GPU passes |
| [RenderDoc](renderdoc.wgsl) | 2D/3D | Debug GPU and rendering |
| [CVar system](cvar_system.wgsl) | 2D/3D | Console variables for runtime tuning |
| [Assert system](assert_system.wgsl) | 2D/3D | Stops on invalid states |
| [Replay system](replay_system.wgsl) | 2D/3D | Playback input/gameplay for debugging |
| [Hot reload shaders](hot_reload_shaders.wgsl) | 2D/3D | Change shaders without restart |
| [Logging system](logging_system.wgsl) | 2D/3D | Write info/warnings/errors |

## Saving and data formats

| Technique | 2D/3D | Description |
|---|---|---|
| [Save game system](save_game_system.wgsl) | 2D/3D | Save progression |
| [Checkpoint system](checkpoint_system.wgsl) | 2D/3D | Checkpoint progression |
| [Binary serialization](binary_serialization.wgsl) | 2D/3D | Fast/compact storage |
| [JSON serialization](json_serialization.wgsl) | 2D/3D | Human-readable data format |
| [Versioned save files](versioned_save_files.wgsl) | 2D/3D | Old saves remain readable |
| [Autosave](autosave.wgsl) | 2D/3D | Automatic saving |
| [Chunk save format](chunk_save_format.wgsl) | 2D/3D | Save world chunks separately |
