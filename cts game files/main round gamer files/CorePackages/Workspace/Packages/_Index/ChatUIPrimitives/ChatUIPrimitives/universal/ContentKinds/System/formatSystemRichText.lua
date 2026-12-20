-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.System.formatSystemRichText
-- Decompile time: 0.68 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local escapeRichText = require(ChatUIPrimitives.Utils.escapeRichText)
local formatInlineIcon = require(ChatUIPrimitives.Utils.formatInlineIcon)

require(script.Parent.SystemTypes)

return function(a1) -- Line: 9; upvalues: escapeRichText (val), formatInlineIcon (val)
    if a1 == nil then
        return ""
    end

    local text = if a1.richText ~= true then escapeRichText(a1.text) else a1.text

    if a1.iconName ~= nil then
        return (("%* %*"):format(
            formatInlineIcon(
                a1.iconName,
                {weight = "600"}
            ),
            text
        ))
    end

    return text
end