-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.Preset.PresetTypes
-- Decompile time: 0.51 ms

local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
local t = require(Parent.t)

return {
    isValid = t.interface({
        fallbackText = t.string,
        presetId = t.string,
        presetVersion = t.optional(t.string),
        displayText = t.string,
    }),
    isValidDraft = t.strictInterface({presetId = t.string, displayText = t.string}),
}