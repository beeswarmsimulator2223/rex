-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.PublishStatus
-- Decompile time: 2.18 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local UniverseConfiguration = require(Parent.DataHydration.UniverseConfiguration)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local useSessionSummary = require(script.Parent.useSessionSummary)

return {
    isPublishLatest = function(a1, a2) -- Line: 27; types: a1: boolean, a2: boolean
        return a1 or a2
    end,
    usePublishStatus = function(a1)
        -- Line: 31
        -- upvalues: React (val), UniverseConfiguration (val), SignalsReact (val), FFlagBuildExperienceModelPicker (val)
        -- upvalues: LocalUserIdStore (val), CreatorAgentChat (val), useSessionSummary (val)
        -- types: a1: table
        local useMemo = React.useMemo
        local v1 = {a1.universeId}
        local v2 = SignalsReact.useSignalState(
            (useMemo(
                function() -- Line: 32; upvalues: UniverseConfiguration (upval), a1 (val)
                    return UniverseConfiguration.getUniverseConfigurationStore().getAndFetchSummary(a1.universeId)
                end,
                v1
            )).data
        )
        v1 = nil

        if FFlagBuildExperienceModelPicker then
            v1 = SignalsReact.useSignalState(LocalUserIdStore.getCurrentUserId)
        end

        local useMemo_2 = React.useMemo
        local v3 = {a1.universeId, a1.placeId, a1.sessionId, v1}
        local hasPublishedTurn = useSessionSummary(
            (useMemo_2(
                function() -- Line: 41; upvalues: CreatorAgentChat (upval), a1 (val)
                    return CreatorAgentChat.getCreatorAgentChatStore().getSessionForProject(a1.universeId, a1.placeId, a1.sessionId)
                end,
                v3
            ))
        ).hasPublishedTurn
        local isActive = false

        if v2 ~= nil then
            isActive = v2.isActive
        end

        return {
            hasPublishedTurn = hasPublishedTurn,
            hasPublishedVersion = isActive,
            isPublishLatest = isActive or hasPublishedTurn,
        }
    end,
}