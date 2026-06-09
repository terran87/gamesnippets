// Bevy ECS system
use bevy::prelude::*;

#[derive(Component)]
struct Position { x: f32, y: f32, z: f32 }

fn move_system(mut q: Query<&mut Position>, time: Res<Time>) {
    for mut p in q.iter_mut() { p.x += vel.x * time.delta_secs(); }  // <-- systems iterate components
}
