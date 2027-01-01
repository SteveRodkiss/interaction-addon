# SRCoder's Interaction System

![Godot 4](https://img.shields.io/badge/Godot-4.x-478cbf?logo=godot-engine)

A small, reusable 3D interaction system for Godot. Aim at an object to focus it, then press an input action to interact. The addon includes reusable player and interactor scenes, focus highlighting, interaction signals, and a sample animated door.

## Video

[![Watch the interaction system demo](https://img.youtube.com/vi/d78AfqU7aUQ/0.jpg)](https://www.youtube.com/watch?v=d78AfqU7aUQ)

Click the preview to watch the video on YouTube.

## Requirements

- Godot 4.x (the included sample project is configured for Godot 4.8).
- A 3D scene using physics collision shapes.

## Install

Copy the `addons/srcoder_interaction_system` folder into the same location in your Godot project (`res://addons/srcoder_interaction_system`). This addon is made up of reusable scenes and scripts; there is no editor plugin that needs to be enabled.

The included demo is `sample_assets/scenes/sample.tscn`. Open this project in Godot and run it to try the player and interactive door.

## Add interactions to your scene

### 1. Add an interactor

Add a `RayCast3D` to your player, usually as a child of the camera so the ray follows the camera's aim. Attach `addons/srcoder_interaction_system/assets/scripts/interactor_3d.gd` to it, or instance `addons/srcoder_interaction_system/player.tscn`, which already contains a camera and interactor.

The interactor checks for targets in front of the ray. Set its `target_position` to the desired reach distance along local negative Z (the default player scene uses 5 units). Make sure the raycast's **Collide With Areas** option is enabled because interactables are `Area3D` nodes.

The interactor script sets its collision mask to **layer 5 only** when it enters the scene tree. Your interactable areas must be on layer 5 for the ray to find them.

### 2. Make an object interactable

1. Add an `Area3D` to the object and attach `addons/srcoder_interaction_system/assets/scripts/interactable_3d.gd`.
2. Add a `CollisionShape3D` beneath the area and size it to the region where the player should be able to target the object.
3. Optionally assign a `MeshInstance3D` to the `focus_mesh` property. This mesh is hidden by default and shown while the object is focused. Set `outline_color` to choose its color.

When `focus_mesh` is assigned, the script sets the area to collision layer 5. If you leave `focus_mesh` empty, set the area's collision layer to layer 5 yourself in the Inspector.

### 3. Handle interaction

`Interactable3D` emits three signals:

- `focused` when the interactor begins targeting it.
- `unfocused` when the interactor stops targeting it.
- `interacted` when the player triggers it.

Connect the `interacted` signal to a method on your object or another node. For example:

```gdscript
extends Node3D

func _ready() -> void:
    $Interactable3D.interacted.connect(_on_interacted)

func _on_interacted() -> void:
    print("This object was interacted with")
```

You can also connect the signals in the editor using the **Node > Signals** panel. Keep the interaction area and its collision shape positioned around the part of the object the player should aim at.

### 4. Configure the input action

The interactor listens for the `interact` input action. In your project, open **Project > Project Settings > Input Map**, add an action named `interact`, and assign a key or button. The sample project maps it to **E**.

## Included scenes

- `addons/srcoder_interaction_system/player.tscn` — a basic `CharacterBody3D` with a camera, movement/look script, and 5-unit interactor ray.
- `addons/srcoder_interaction_system/mouse_lock.tscn` — captures the mouse on start and toggles mouse capture with **Esc**.
- `sample_assets/scenes/sample.tscn` — a small playable sample containing the player and an animated door. The door's interactable area connects `interacted` to its `toggle()` method.

The supplied player controller also expects `left`, `right`, `up`, and `down` input actions for movement and uses `ui_accept` to jump. The sample project maps movement to **WASD**; Godot's default `ui_accept` binding commonly uses **Space**. These controls belong to the example player, not the interaction scripts, so configure or replace them to fit your game.

## Troubleshooting

- **The target never focuses:** Check that the raycast points toward the target, reaches it, has **Collide With Areas** enabled, and that the interactable `Area3D` is on collision layer 5 with a correctly sized collision shape.
- **The focus highlight is missing:** Assign a valid `MeshInstance3D` to `focus_mesh`. The assigned mesh is hidden until focused; `outline_color` sets its material color.
- **The interact action does nothing:** Confirm the project has an input action named exactly `interact`, and connect the interactable's `interacted` signal to your behavior.

## License

The addon is released under the [CC0 1.0 Universal license](addons/srcoder_interaction_system/license.md).
