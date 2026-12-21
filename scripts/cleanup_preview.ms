/*
    ArchViz Automation Toolkit
    Tool: Cleanup Preview
    Version: 0.1.0
    Compatibility target: 3ds Max 2024+

    REPORT ONLY. This script does not delete, merge, or alter any nodes.
*/

(
    local report = "CLEANUP PREVIEW - REPORT ONLY\n"
    report += "==============================\n\n"
    local hiddenNodes = #()
    local frozenNodes = #()
    local emptyGroups = #()

    for n in objects do
    (
        if n.isHidden do append hiddenNodes n
        if n.isFrozen do append frozenNodes n
        if (isGroupHead n) and (n.children.count == 0) do append emptyGroups n
    )

    report += ("Hidden objects: " + hiddenNodes.count as string + "\n")
    for n in hiddenNodes do report += ("  - " + n.name + "\n")

    report += ("\nFrozen objects: " + frozenNodes.count as string + "\n")
    for n in frozenNodes do report += ("  - " + n.name + "\n")

    report += ("\nEmpty group heads: " + emptyGroups.count as string + "\n")
    for n in emptyGroups do report += ("  - " + n.name + "\n")

    report += "\nNo scene changes were made.\n"
    messageBox report title:"ArchViz Cleanup Preview"
)
