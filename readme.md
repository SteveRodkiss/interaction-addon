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

1. Download `srcoder_interactions_system_addon.zip` from the [GitHub Releases page](https://github.com/SteveRodkiss/interaction-addon/releases).
2. Extract the ZIP into the root folder of your Godot project. Keep the folder structure from the archive so the addon is at `res://addons/srcoder_interaction_system/`.
3. Open or return to your project in Godot and let the FileSystem dock finish importing the files.

The ZIP contains the addon files and does not need to be enabled as an editor plugin. The repository also contains a sample scene at `sample_assets/scenes/sample.tscn`.

## Add interactions to your scene

### 1. Add the player and configure its controls

In the Godot FileSystem dock, drag `addons/srcoder_interaction_system/player.tscn` into your scene. This player scene already includes a camera and interaction ray; you do not need to add a separate `RayCast3D`.

Add these actions in **Project > Project Settings > Input Map** so the included player works:

- `up` — for example, **W**
- `down` — for example, **S**
- `left` — for example, **A**
- `right` — for example, **D**
- `interact` — for example, **E**

The player also jumps with `ui_accept` (commonly **Space** in Godot's default input map). Use your preferred keys if desired, but keep the action names exactly as listed.

The player's interactor ray points along local negative Z and has a default reach of 5 units. Its script sets the collision mask to **layer 5 only**. Make sure the raycast's **Collide With Areas** option is enabled because interactables are `Area3D` nodes.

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

## Included scenes

- `addons/srcoder_interaction_system/player.tscn` — a basic `CharacterBody3D` with a camera, movement/look script, and 5-unit interactor ray.
- `addons/srcoder_interaction_system/mouse_lock.tscn` — captures the mouse on start and toggles mouse capture with **Esc**.
- `sample_assets/scenes/sample.tscn` — a small sample scene in the repository containing the player and an animated door. The door's interactable area connects `interacted` to its `toggle()` method. This sample scene is not part of the release ZIP.

## Troubleshooting

- **The target never focuses:** Check that the raycast points toward the target, reaches it, has **Collide With Areas** enabled, and that the interactable `Area3D` is on collision layer 5 with a correctly sized collision shape.
- **The focus highlight is missing:** Assign a valid `MeshInstance3D` to `focus_mesh`. The assigned mesh is hidden until focused; `outline_color` sets its material color.
- **The interact action does nothing:** Confirm the project has an input action named exactly `interact`, and connect the interactable's `interacted` signal to your behavior.

## License

The addon is released under the [CC0 1.0 Universal license](addons/srcoder_interaction_system/license.md).
