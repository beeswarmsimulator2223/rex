-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.hasPresetEmoji
-- Decompile time: 1.69 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint = require(Parent.SharedFlags).EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint

require(ExpChat.Stores.GetPresetChatStore.createPresetChatStore)

return function(a1)
    -- Line: 10
    -- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (val)
    -- types: a1: table
    local v1, v2

    if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
        return false
    end

    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = nil
        v2 = nil

        for k, n in j.categories, v1, v2 do
            for m, i5 in n.contents or {} do
                if i5.kind == "Emoji" then
                    return true
                end
            end
        end
    end

    return false
end