-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Autocomplete.PresetEntryText
-- Decompile time: 1.02 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local getPresetIconRichText = require(Parent.ExpChatShared).getPresetIconRichText

local function getIconSuffix(a1) -- Line: 16; upvalues: getPresetIconRichText (val); types: a1: number
    return ((" %*"):format((getPresetIconRichText(a1))))
end

return {
    decorate = function(a1, a2) -- Line: 20; upvalues: getPresetIconRichText (val); types: a1: string, a2: number
        return a1 .. (" %*"):format((getPresetIconRichText(a2)))
    end,
    undecorate = function(a1, a2) -- Line: 32; upvalues: getPresetIconRichText (val); types: a1: string, a2: number
        local v1 = (" %*"):format((getPresetIconRichText(a2)))

        if string.sub(a1, -#v1) == v1 then
            return (string.sub(a1, 1, #a1 - #v1))
        end

        return a1
    end,
}