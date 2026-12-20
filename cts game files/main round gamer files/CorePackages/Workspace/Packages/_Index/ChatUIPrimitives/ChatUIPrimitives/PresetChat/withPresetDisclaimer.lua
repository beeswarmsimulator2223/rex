-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.PresetChat.withPresetDisclaimer
-- Decompile time: 2.48 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
require(ChatUIPrimitives.UniversalMessage.Types)

local function hasPreset(a1) -- Line: 12
    local v1 = nil
    local v2 = nil

    for i, j in a1.categories, v1, v2 do
        for k, n in j.items do
            if n.content.kind == "preset" then
                return true
            end
        end
    end

    return false
end

return function(a1, a2) -- Line: 23; upvalues: hasPreset (val); types: a1: table, a2: function
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        if j.footerText == nil and hasPreset(j) then
            j = table.clone(j)
            j.footerText = a2("Feature.Chat.PresetChat.Disclaimer")
        end

        table.insert(v1, j)
    end

    return v1
end