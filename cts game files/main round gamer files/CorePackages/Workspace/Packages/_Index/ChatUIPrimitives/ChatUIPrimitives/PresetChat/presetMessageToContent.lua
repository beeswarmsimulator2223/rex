-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.PresetChat.presetMessageToContent
-- Decompile time: 0.97 ms

local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
local EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint = require(Parent.SharedFlags).EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint

require(script.Parent.Types)
require(script.Parent.Parent.UniversalMessage.Types)

return {
    presetMessageToContent = function(a1) -- Line: 20; upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (val)
        if a1.presetId == "" then
            return nil
        end

        local v1 = {kind = "preset", presetId = a1.presetId}
        local text = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
            a1.value
        else
            a1.text
        v1.text = text
        v1.presetVersion = a1.presetVersion

        return v1
    end,
    presetMessageToExpressionItem = function(a1) -- Line: 34; upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (val)
        local v1

        if a1.presetId ~= "" then
            local v2 = {kind = "preset", presetId = a1.presetId}
            local text = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
                a1.value
            else
                a1.text
            v2.text = text
            v2.presetVersion = a1.presetVersion
            v1 = v2
        else
            v1 = nil
        end

        if v1 == nil then
            return nil
        end

        return {content = v1}
    end,
}