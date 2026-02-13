## Why

The PlaySpecI project currently has cameras in both the main scene and player scene, but there's no dedicated environment to test, iterate on, and demonstrate camera behaviors. A dedicated camera test scene is needed to experiment with camera smoothing, zoom levels, boundaries, and different follow modes without affecting the main gameplay scenes.

## What Changes

- Create a new `scenes/tests/camera_test.tscn` scene with a larger test environment
- Add test entities: moving platforms, multiple targets, boundary areas
- Implement camera controller script with configurable parameters (smoothing, zoom, offset)
- Add UI overlay for real-time camera parameter adjustment
- Create test cases for different camera modes (follow, static, bounded)

## Capabilities

### New Capabilities
- `camera-test-scene`: A dedicated test environment for camera behavior validation and iteration
- `camera-controller`: A reusable camera control script with configurable smoothing, zoom, and bounds

### Modified Capabilities

## Impact

- New files in `scenes/tests/` directory
- New file `scripts/camera_controller.gd`
- No breaking changes to existing main.tscn or player.tscn
