/*
    ArchViz Automation Toolkit
    Tool: Batch Rename Selected Objects
    Version: 0.1.0
    Compatibility target: 3ds Max 2024+

    Only selected objects are renamed. Use Undo (Ctrl+Z) to revert.
*/

rollout AVT_BatchRename "ArchViz Batch Rename" width:320
(
    editText prefixField "Prefix:" text:"ARCH_" width:280
    editText startField "Start number:" text:"001" width:280
    checkbox keepOldName "Append original name" checked:false
    button previewBtn "Preview names" width:280 height:28
    button renameBtn "Rename selected objects" width:280 height:34

    fn makeNewName obj index prefix startNum appendOld =
    (
        local digits = startNum as string
        local numberText = (index + (startNum as integer) - 1) as string
        while numberText.count < digits.count do numberText = "0" + numberText
        local result = prefix + numberText
        if appendOld do result += ("_" + obj.name)
        result
    )

    on previewBtn pressed do
    (
        if selection.count == 0 then
            messageBox "Select one or more objects first." title:"Batch Rename"
        else
        (
            local preview = "Preview (no changes made):\n\n"
            local i = 1
            for obj in selection do
            (
                preview += (obj.name + "  ->  " + makeNewName obj i prefixField.text startField.text keepOldName.checked + "\n")
                i += 1
            )
            messageBox preview title:"Rename Preview"
        )
    )

    on renameBtn pressed do
    (
        if selection.count == 0 then
            messageBox "Select one or more objects first." title:"Batch Rename"
        else if (try (startField.text as integer) > 0 catch false) == false then
            messageBox "Start number must be a positive integer." title:"Batch Rename"
        else
        (
            undo "ArchViz Batch Rename" on
            (
                local i = 1
                for obj in selection do
                (
                    obj.name = makeNewName obj i prefixField.text startField.text keepOldName.checked
                    i += 1
                )
            )
            messageBox ("Renamed " + selection.count as string + " selected object(s).") title:"Batch Rename"
        )
    )
)

createDialog AVT_BatchRename
