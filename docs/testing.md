# Testing checklist

The scripts are initial community utilities and should be validated against real 3ds Max installations before being described as production-certified.

## Suggested test environment
- Autodesk 3ds Max 2024 or newer
- A disposable test scene
- At least two cameras, several lights, and a mix of hidden/frozen objects

## Checks
- [ ] Run each script from Scripting → Run Script.
- [ ] Confirm the scene report saves a readable TXT file.
- [ ] Confirm batch rename preview makes no changes.
- [ ] Confirm batch rename affects selected objects only.
- [ ] Confirm Ctrl+Z restores original names.
- [ ] Confirm camera checker reports current output dimensions.
- [ ] Confirm cleanup preview does not modify the scene.
- [ ] Test with an empty scene and a scene with no cameras.

## Known limitations
- MAXScript APIs and node behavior can vary by 3ds Max release.
- The first release has not been tested across every 3ds Max build or renderer.
- Treat the scripts as a starting point; report compatibility issues with exact version details.
