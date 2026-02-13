## 1. Setup Test Environment

- [ ] 1.1 Create scenes/tests/ directory structure
- [ ] 1.2 Create base camera_test.tscn scene file with Node2D root
- [ ] 1.3 Add test environment visual elements (ground, background)

## 2. Implement Camera Controller Script

- [ ] 2.1 Create scripts/camera_controller.gd extending Camera2D
- [ ] 2.2 Add @export variables: smoothing_speed (float), zoom_level (Vector2), target_offset (Vector2)
- [ ] 2.3 Add @export variable for camera mode enum (FOLLOW, STATIC)
- [ ] 2.4 Add @export variable for target Node2D reference
- [ ] 2.5 Implement follow mode with smoothing interpolation
- [ ] 2.6 Implement static mode that maintains fixed position
- [ ] 2.7 Implement boundary limit enforcement using Camera2D limit properties
- [ ] 2.8 Ensure runtime parameter changes apply immediately

## 3. Create Test Entities

- [ ] 3.1 Add static test object (visible marker)
- [ ] 3.2 Add moving platform with AnimationPlayer or code-based movement
- [ ] 3.3 Add controllable player character in test scene (can reuse player.gd or create test variant)
- [ ] 3.4 Add visible boundary markers indicating camera limit zones

## 4. Build Test Scene

- [ ] 4.1 Instantiate Camera2D with camera_controller.gd script in scene
- [ ] 4.2 Configure camera target references to test entities
- [ ] 4.3 Set up camera boundary limits matching scene dimensions
- [ ] 4.4 Test scene opens and runs without errors

## 5. Add UI for Runtime Testing

- [ ] 5.1 Add CanvasLayer with UI controls for camera mode switching
- [ ] 5.2 Add sliders/controls for smoothing_speed adjustment
- [ ] 5.3 Add controls for zoom_level modification
- [ ] 5.4 Verify UI controls update camera behavior in real-time

## 6. Validation

- [ ] 6.1 Test camera follows target in follow mode
- [ ] 6.2 Test camera remains static in static mode
- [ ] 6.3 Test camera respects boundaries at all edges
- [ ] 6.4 Test scene loads independently without dependencies on main.tscn
- [ ] 6.5 Verify all spec scenarios pass
