## Context

The PlaySpecI Godot 4 project currently has Camera2D nodes in both the main scene (static camera at center) and player scene (camera attached to player). However, there's no isolated environment to test camera behaviors, leading to:
- Camera experimentation happening in production scenes
- Risk of breaking main gameplay when adjusting camera settings
- No systematic way to validate camera behavior across different scenarios

This design creates a dedicated test environment with configurable camera controls.

## Goals / Non-Goals

**Goals:**
- Create an isolated test scene for camera behavior validation
- Implement a reusable camera controller with configurable parameters
- Enable real-time parameter adjustment via UI
- Test different camera modes: follow, static, and bounded

**Non-Goals:**
- Replacing existing cameras in main.tscn or player.tscn
- Implementing advanced camera effects (shake, rotation, post-processing)
- Multiplayer camera splitting
- 3D camera support (project is 2D only)

## Decisions

**Decision: Use Godot's built-in Camera2D as base**
- Rationale: Camera2D provides smoothing, limits, and zoom natively
- Alternative considered: Custom camera implementation - rejected due to unnecessary complexity

**Decision: Camera parameters exposed via @export for editor tuning**
- Rationale: Godot's inspector integration provides immediate visual feedback
- Alternative considered: JSON config file - rejected, inspector is more ergonomic for this use case

**Decision: Separate test entities from controller logic**
- Rationale: Allows testing camera with different target types without code changes
- Implementation: Camera controller uses Node2D target reference, not hardcoded player

## Risks / Trade-offs

**[Risk] Test scene may diverge from main scene scale/physics**
→ Mitigation: Keep test environment dimensions proportional to main scene, use same physics settings

**[Risk] Camera controller may be over-engineered for simple needs**
→ Mitigation: Start with minimal feature set, extend only when needed

## Migration Plan

No migration needed - this is purely additive. Existing scenes remain unchanged.

Deployment steps:
1. Create scenes/tests/ directory
2. Add camera_test.tscn and camera_controller.gd
3. Test in isolation
4. Future: Camera controller can be optionally adopted by main scenes if desired

## Open Questions

None at this stage.
