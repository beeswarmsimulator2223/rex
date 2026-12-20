-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.ExpChatPresetChatEmojiEffectExperimentation
-- Decompile time: 5.09 ms

local Parent = (script:FindFirstAncestor("SocialExperiments")).Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local u15 = game:DefineFastString("ExpChatPresetChatEmojiEffectExperimentLayer", "UniverseChat.PresetChat.Emojis.Experiment1")
local u21 = game:DefineFastString("ExpChatPresetChatEmojiEffectChatWindowEnlargeVariable", "hasChatWindowEnlargeEffect")
local u27 = game:DefineFastString("ExpChatPresetChatEmojiEffectBorderlessBubbleChatVariable", "hasBorderlessBubbleChatEffect")
local u33 = game:DefineFastFlag("ExpChatPresetChatEmojiEffectExperimentEnabled", false)
local u34 = false

local function getAssignment(a1) -- Line: 21; upvalues: ExperimentCacheManager (val), u15 (val); types: a1: string
    local v1 = ExperimentCacheManager.default:getLayerVariables(u15)

    if v1 and v1[a1] ~= nil then
        return v1[a1]
    end

    return nil
end

local function getIsTreatment(a1)
    -- Line: 32
    -- upvalues: u33 (val), ExperimentCacheManager (val), u15 (val)
    -- types: a1: string
    if not u33 then
        return false
    end

    local v1 = ExperimentCacheManager.default:getLayerVariables(u15)
    local v2 = if not v1 then nil else if v1[a1] == nil then nil else v1[a1]
    v1 = true

    if v2 ~= true then
        v1 = v2 == 1
    end

    return v1
end

return {
    getHasChatWindowEnlargeEffect = function() -- Line: 43; upvalues: u21 (val), u33 (val), ExperimentCacheManager (val), u15 (val)
        if not u33 then
            return false
        end

        local v1 = ExperimentCacheManager.default:getLayerVariables(u15)
        local v2 = if not v1 then nil else if v1[u21] == nil then nil else v1[u21]
        local v3 = true

        if v2 ~= true then
            v3 = v2 == 1
        end

        return v3
    end,
    getHasBorderlessBubbleChatEffect = function() -- Line: 47; upvalues: u27 (val), u33 (val), ExperimentCacheManager (val), u15 (val)
        if not u33 then
            return false
        end

        local v1 = ExperimentCacheManager.default:getLayerVariables(u15)
        local v2 = if not v1 then nil else if v1[u27] == nil then nil else v1[u27]
        local v3 = true

        if v2 ~= true then
            v3 = v2 == 1
        end

        return v3
    end,
    logExposure = function()
        -- Line: 55
        -- upvalues: u33 (val), u34 (ref), u21 (val), ExperimentCacheManager (val), u15 (val), u27 (val)
        if u33 and not u34 then
            local v1 = u15
            local v2 = ExperimentCacheManager.default:getLayerVariables(v1)

            if (if not v2 then nil else if v2[u21] == nil then nil else v2[u21]) == nil then
                v1 = u15
                v2 = ExperimentCacheManager.default:getLayerVariables(v1)

                if (if not v2 then nil else if v2[u27] == nil then nil else v2[u27]) == nil then
                    return
                end
            end

            u34 = true
            pcall(function() -- Line: 71; upvalues: ExperimentCacheManager (upval), u15 (upval)
                local v1 = u15
                ExperimentCacheManager.default:logLayerExposure(v1)
            end)
        end
    end,
    isExperimentEnabled = u33,
}