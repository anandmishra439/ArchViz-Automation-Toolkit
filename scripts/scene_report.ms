/*
    ArchViz Automation Toolkit
    Tool: Scene Report
    Version: 0.1.0
    Compatibility target: 3ds Max 2024+

    Creates a text report. Does not modify the scene.
*/

(
    local report = ""
    local totalNodes = objects.count
    local cameraNodes = #()
    local lightNodes = #()
    local hiddenCount = 0
    local frozenCount = 0

    for n in objects do
    (
        if superclassof n == camera do append cameraNodes n
        if superclassof n == light do append lightNodes n
        if n.isHidden do hiddenCount += 1
        if n.isFrozen do frozenCount += 1
    )

    report += "ARCHVIZ AUTOMATION TOOLKIT - SCENE REPORT\n"
    report += "========================================\n\n"
    report += ("Scene: " + maxFileName + "\n")
    report += ("3ds Max version: " + (maxVersion())[1] as string + "\n\n")
    report += ("Geometry / object nodes: " + totalNodes as string + "\n")
    report += ("Cameras: " + cameraNodes.count as string + "\n")
    report += ("Lights: " + lightNodes.count as string + "\n")
    report += ("Hidden objects: " + hiddenCount as string + "\n")
    report += ("Frozen objects: " + frozenCount as string + "\n\n")

    report += "CAMERAS\n-------\n"
    if cameraNodes.count == 0 then report += "No cameras found.\n"
    for c in cameraNodes do report += (c.name + "\n")

    report += "\nLIGHTS\n------\n"
    if lightNodes.count == 0 then report += "No lights found.\n"
    for l in lightNodes do report += (l.name + "\n")

    local outPath = getSaveFileName caption:"Save Scene Report" filename:(getDir #scene + "scene_report.txt") types:"Text file (*.txt)|*.txt|"
    if outPath != undefined do
    (
        local f = createFile outPath
        format "%" report to:f
        close f
        messageBox ("Scene report saved:\n" + outPath) title:"ArchViz Scene Report"
    )
)
