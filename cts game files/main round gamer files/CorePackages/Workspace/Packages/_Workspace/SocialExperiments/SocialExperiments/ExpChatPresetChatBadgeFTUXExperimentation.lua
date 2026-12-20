-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.ExpChatPresetChatBadgeFTUXExperimentation
-- Decompile time: 6.71 ms

local Parent = script:FindFirstAncestor("SocialExperiments").Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local FFlagExpChatPresetChatBadgeExperimentCleanup = require(Parent.SharedFlags).FFlagExpChatPresetChatBadgeExperimentCleanup
local u19 = game:DefineFastString("ExpChatPresetChatBadgeFTUXExperimentLayer", "UniverseChat.PresetChat")
local u25 = game:DefineFastString("ExpChatPresetChatBadgeFTUXVariable", "ChatIconBadged")
local u31 = game:DefineFastFlag("ExpChatEnablePresetChatBadgeFTUXExperimentation", false)
local u37 = game:DefineFastInt("ExpChatPresetChatIconBadgeOverride", 0)
local u38 = false

local function getChatIconBadged() -- Line: 21; upvalues: ExperimentCacheManager (val), u19 (val), u25 (val)
    local v1 = ExperimentCacheManager.default:getLayerVariables(u19)

    if v1 and v1[u25] ~= nil then
        return v1[u25]
    end

    return nil
end

return {
    getShouldShowPresetChatIconBadge = function()
        -- Line: 32
        -- upvalues: u37 (val), u31 (val), FFlagExpChatPresetChatBadgeExperimentCleanup (val)
        -- upvalues: ExperimentCacheManager (val), u19 (val), u25 (val)
        local v1

        if u37 == 1 then
            return true
        end

        if u37 == 2 then
            return false
        end

        if not u31 then
            if FFlagExpChatPresetChatBadgeExperimentCleanup then
                return false
            end

            return true
        end

        local v2 = ExperimentCacheManager.default:getLayerVariables(u19)

        if (if not v2 then nil else if v2[u25] == nil then nil else v2[u25]) == nil then
            if FFlagExpChatPresetChatBadgeExperimentCleanup then
                return false
            end

            return true
        end

        if not FFlagExpChatPresetChatBadgeExperimentCleanup then
            return v1 == 1
        end

        v2 = true

        if v1 ~= true then
            v2 = v1 == 1
        end

        return v2
    end,
    logExposure = function() -- Line: 63; upvalues: u31 (val), u38 (ref), ExperimentCacheManager (val), u19 (val), u25 (val)
        if u31 and not u38 then
            local v1 = u19
            local v2 = ExperimentCacheManager.default:getLayerVariables(v1)

            if (if not v2 then nil else if v2[u25] == nil then nil else v2[u25]) == nil then
                return
            end

            u38 = true
            pcall(function() -- Line: 73; upvalues: ExperimentCacheManager (upval), u19 (upval)
                local v1 = u19
                ExperimentCacheManager.default:logLayerExposure(v1)
            end)
        end
    end,
    isExperimentEnabled = u31,
}