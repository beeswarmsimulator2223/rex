-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.ExpChatGlobalTabDefaultExperimentation
-- Decompile time: 4.11 ms

local Parent = (script:FindFirstAncestor("SocialExperiments")).Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local u15 = game:DefineFastString("ExpChatGlobalTabDefaultExperimentLayer", "ExperienceChat.TabOrder")
local u21 = game:DefineFastString("ExpChatGlobalTabDefaultVariant", "globalTabDefault")
local u27 = game:DefineFastString("ExpChatGlobalTabBubbleChatVariant", "globalTabBubbleChat")
local u33 = game:DefineFastString("ExpChatGlobalTabMessagePrefixVariant", "globalTabMessagePrefix")
local u39 = game:DefineFastString("ExpChatGlobalTabShortWelcomeVariant", "globalTabShortWelcomeMessage")
local u45 = game:DefineFastFlag("ForceEnableExpChatGlobalTabDefault", false)
local u51 = game:DefineFastFlag("ForceEnableExpChatGlobalTabBubbleChat", false)
local u57 = game:DefineFastFlag("ForceEnableExpChatGlobalTabMessagePrefix", false)
local u63 = game:DefineFastFlag("ForceEnableExpChatGlobalTabShortWelcome", false)

local function getIsUserInTreatment(a1)
    -- Line: 43
    -- upvalues: ExperimentCacheManager (val), u15 (val)
    -- types: a1: string
    local v1 = ExperimentCacheManager.default:getLayerVariables(u15)

    if v1 and v1[a1] ~= nil then
        return v1[a1]
    end

    return false
end

return {
    getIsGlobalTabDefault = function() -- Line: 54; upvalues: u45 (val), u21 (val), ExperimentCacheManager (val), u15 (val)
        local v1 = u45

        if not v1 then
            local v2 = ExperimentCacheManager.default:getLayerVariables(u15)

            if v2 and v2[u21] ~= nil then
                return v2[u21]
            end

            v1 = false
        end

        return v1
    end,
    getIsGlobalBubbleChatEnabled = function() -- Line: 60; upvalues: u51 (val), u27 (val), ExperimentCacheManager (val), u15 (val)
        local v1 = u51

        if not v1 then
            local v2 = ExperimentCacheManager.default:getLayerVariables(u15)

            if v2 and v2[u27] ~= nil then
                return v2[u27]
            end

            v1 = false
        end

        return v1
    end,
    getIsGlobalMessagePrefixEnabled = function() -- Line: 66; upvalues: u57 (val), u33 (val), ExperimentCacheManager (val), u15 (val)
        local v1 = u57

        if not v1 then
            local v2 = ExperimentCacheManager.default:getLayerVariables(u15)

            if v2 and v2[u33] ~= nil then
                return v2[u33]
            end

            v1 = false
        end

        return v1
    end,
    getGlobalWelcomeMessageKey = function() -- Line: 73; upvalues: u63 (val), u39 (val), ExperimentCacheManager (val), u15 (val)
        local v1 = u63

        if not v1 then
            local v2 = ExperimentCacheManager.default:getLayerVariables(u15)
            v1 = if not v2 then false else if v2[u39] == nil then false else v2[u39]
        end

        if v1 then
            return "CoreScripts.TextChat.ChatWindow.ChatEnabled.Global3"
        end

        return "CoreScripts.TextChat.ChatWindow.ChatEnabled.Global2"
    end,
    logExposure = function() -- Line: 82; upvalues: ExperimentCacheManager (val), u15 (val)
        if ExperimentCacheManager.default:getLayerVariables(u15) ~= nil then
            ExperimentCacheManager.default:logLayerExposure(u15)
        end
    end,
}