-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.AppChatPerfExperimentation
-- Decompile time: 3.71 ms

local Parent = (script:FindFirstAncestor("SocialExperiments")).Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local u15 = game:DefineFastString("AppChatPerfExperimentLayer", "Party.Chat.Perf")

local function getIsUserInTreatment(a1)
    -- Line: 8
    -- upvalues: u15 (val), ExperimentCacheManager (val)
    -- types: a1: string
    local v1 = ExperimentCacheManager.default:getLayerVariables(u15)

    if v1 and v1[a1] ~= nil then
        return v1[a1]
    end

    return false
end

return {
    getChatLandingPaginationEnabled = function() -- Line: 19; upvalues: u15 (val), ExperimentCacheManager (val)
        local v1 = ExperimentCacheManager.default:getLayerVariables(u15)

        if v1 and v1.IsChatLandingPaginationEnabled ~= nil then
            return v1.IsChatLandingPaginationEnabled
        end

        return false
    end,
    getChatConversationPaginationEnabled = function() -- Line: 23; upvalues: u15 (val), ExperimentCacheManager (val)
        local v1 = ExperimentCacheManager.default:getLayerVariables(u15)

        if v1 and v1.IsChatConversationPaginationEnabled ~= nil then
            return v1.IsChatConversationPaginationEnabled
        end

        return false
    end,
    getChatMembersPaginationEnabled = function() -- Line: 27; upvalues: u15 (val), ExperimentCacheManager (val)
        local v1 = ExperimentCacheManager.default:getLayerVariables(u15)

        if v1 and v1.IsChatMembersPaginationEnabled ~= nil then
            return v1.IsChatMembersPaginationEnabled
        end

        return false
    end,
    getChatConversationRenderingFixEnabled = function() -- Line: 31; upvalues: u15 (val), ExperimentCacheManager (val)
        local v1 = ExperimentCacheManager.default:getLayerVariables(u15)

        if v1 and v1.IsChatConversationRenderingFixEnabled ~= nil then
            return v1.IsChatConversationRenderingFixEnabled
        end

        return false
    end,
    logExposure = function() -- Line: 35; upvalues: u15 (val), ExperimentCacheManager (val)
        if ExperimentCacheManager.default:getLayerVariables(u15) ~= nil then
            ExperimentCacheManager.default:logLayerExposure(u15)
        end
    end,
}