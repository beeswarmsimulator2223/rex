-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.ExpChatMessageHistoryExperimentation
-- Decompile time: 2.97 ms

local Parent = (script:FindFirstAncestor("SocialExperiments")).Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local u15 = game:DefineFastString("ExpChatMessageHistoryLayer", "ExperienceChat.MessageHistory")
local u21 = game:DefineFastString("ExpChatHistoryMessageCountVariable", "historyMessageCount")
local u27 = game:DefineFastString("ExpChatHistoryMaxAgeSecondsVariable", "historyMaxAgeSeconds")
local u33 = game:DefineFastFlag("ForceEnableExpChatMessageHistory", false)
local u39 = game:DefineFastInt("DebugExpChatHistoryMessageCount", 10)
local u45 = game:DefineFastInt("DebugExpChatHistoryMaxAgeSeconds", 0)
local u46 = nil
local u47 = false

return {
    getHistoryArm = function(a1)
        -- Line: 25
        -- upvalues: u46 (ref), ExperimentCacheManager (val), u15 (val), u21 (val), u33 (val), u39 (val), u45 (val)
        -- upvalues: u27 (val)
        -- types: a1: boolean
        if not a1 then
            return nil
        end

        if u46 then
            return u46
        end

        local v1 = ExperimentCacheManager.default:getLayerVariables(u15)

        if v1 ~= nil and v1[u21] ~= nil then
            u46 = {maxCount = v1[u21] or 0, maxAgeSeconds = v1[u27] or 0}
            return u46
        end

        if u33 then
            return {maxCount = u39, maxAgeSeconds = u45}
        end

        return nil
    end,
    logExposure = function(a1)
        -- Line: 52
        -- upvalues: u47 (ref), ExperimentCacheManager (val), u15 (val), u21 (val)
        -- types: a1: boolean
        if not u47 and a1 then
            local v1 = u15
            local v2 = ExperimentCacheManager.default:getLayerVariables(v1)

            if v2 ~= nil and v2[u21] ~= nil then
                u47 = true
                pcall(function() -- Line: 63; upvalues: ExperimentCacheManager (upval), u15 (upval)
                    local v1 = u15
                    ExperimentCacheManager.default:logLayerExposure(v1)
                end)
            end
        end
    end,
}