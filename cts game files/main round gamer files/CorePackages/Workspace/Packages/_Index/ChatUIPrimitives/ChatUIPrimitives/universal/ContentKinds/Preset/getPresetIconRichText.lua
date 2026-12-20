-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.Preset.getPresetIconRichText
-- Decompile time: 1.77 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local Foundation = require(Parent.Foundation)
local formatInlineIcon = require(ChatUIPrimitives.Utils.formatInlineIcon)
local IconName = Foundation.Enums.IconName

local function ceilToEven(a1) -- Line: 13; types: a1: number
    return (math.max(0, (math.ceil(a1 / 2)) * 2))
end

local function getPresetIconSize(a1) -- Line: 18; types: a1: number
    return (math.max(0, (math.ceil(a1 * 3 / 4 / 2)) * 2))
end

return function(a1) -- Line: 22; upvalues: formatInlineIcon (val), IconName (val); types: a1: number
    return formatInlineIcon(
        IconName.LightningBolt,
        {
            weight = "700",
            size = tostring((math.max(0, (math.ceil(a1 * 3 / 4 / 2)) * 2))),
        }
    )
end