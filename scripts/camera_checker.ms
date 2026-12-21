/*
    ArchViz Automation Toolkit
    Tool: Camera Checker
    Version: 0.1.0
    Compatibility target: 3ds Max 2024+

    Reports camera nodes and current render output dimensions.
    Does not modify camera settings.
*/

(
    local cams = for n in objects where superclassof n == camera collect n
    local msg = "CAMERA CHECKER\n==============\n\n"
    msg += ("Render output: " + renderWidth as string + " x " + renderHeight as string + "\n\n")
    if cams.count == 0 then
        msg += "No camera objects found in this scene.\n"
    else
    (
        msg += ("Cameras found: " + cams.count as string + "\n\n")
        for c in cams do
        (
            msg += ("Name: " + c.name + "\n")
            msg += ("Class: " + (classof c) as string + "\n")
            msg += ("Hidden: " + c.isHidden as string + "\n")
            msg += "------------------------------\n"
        )
    )
    messageBox msg title:"ArchViz Camera Checker"
)
