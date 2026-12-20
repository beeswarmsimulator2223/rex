-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.ExperienceInviteCard.joinInvite
-- Decompile time: 3.94 ms

local Parent = script.Parent
local Parent_2 = Parent:FindFirstAncestor("SocialCards").Parent
local AnalyticsReporters = (require(Parent_2.Analytics)).AnalyticsReporters
local ExperienceService_2 = require(Parent_2.ExperienceService)
local RobloxAppSessionization = require(Parent_2.RobloxAppSessionization)
local DiscoveryAnalytics = require(Parent_2.DiscoveryAnalytics)
local FFlagEnableExperienceInviteCardJoinAnalytics = require(Parent_2.SharedFlags).FFlagEnableExperienceInviteCardJoinAnalytics
local FFlagExperienceInviteCardFollowInviter = require(Parent:FindFirstAncestor("SocialCards").Flags.FFlagExperienceInviteCardFollowInviter)

require(Parent.InviteTypes)

local leaveCurrentExperience = require(Parent.leaveCurrentExperience)
local logJoinClick = (require(Parent.logJoinClick)).logJoinClick
local ExperienceService = ExperienceService_2.ExperienceService
local GameParams = ExperienceService_2.GameParams
local EventIngest = AnalyticsReporters.EventIngest
local SessionType = RobloxAppSessionization.SessionType
local SetGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local gamePlayIntent = DiscoveryAnalytics.Events.gamePlayIntent
local ChatInviteCard = DiscoveryAnalytics.Constants.Context.ChatInviteCard

return function(a1, a2)
    -- Line: 34
    -- upvalues: FFlagEnableExperienceInviteCardJoinAnalytics (val), SetGamePlaySession (val), SessionType (val)
    -- upvalues: logJoinClick (val), gamePlayIntent (val), EventIngest (val), ChatInviteCard (val), GameParams (val)
    -- upvalues: FFlagExperienceInviteCardFollowInviter (val), leaveCurrentExperience (val), ExperienceService (val)
    -- types: a2: table
    local placeId = a1.placeId
    local v1 = nil

    if FFlagEnableExperienceInviteCardJoinAnalytics then
        pcall(function()
            -- Line: 39
            -- upvalues: SetGamePlaySession (upval), SessionType (upval), logJoinClick (upval), a2 (val), placeId (val)
            SetGamePlaySession(game:GetService("SessionService"), SessionType.StructuralIdentifier.GamePlayFromChat, true)
            logJoinClick({conversationId = a2.conversationId, placeId = placeId})
        end)

        function v1(a1)
            -- Line: 47
            -- upvalues: gamePlayIntent (upval), EventIngest (upval), ChatInviteCard (upval), placeId (val), a2 (val)
            -- types: a1: string?
            pcall(
                gamePlayIntent,
                EventIngest.new(game:GetService("EventIngestService")),
                ChatInviteCard,
                {
                    placeId = placeId,
                    rootPlaceId = tonumber(a2.rootPlaceId),
                    universeId = a2.universeId,
                    conversationId = a2.conversationId,
                    joinAttemptId = a1,
                }
            )
        end
    end

    local fromParams = GameParams.fromParams
    local v2 = {placeId = tonumber(placeId)}
    v2.userId = if not FFlagExperienceInviteCardFollowInviter or not a1.followUserId then
        nil
    else
        tonumber(a1.followUserId)
    v2.gameInstanceId = a1.gameInstanceId
    v2.launchData = a1.launchData
    v2.referredByPlayerId = if not FFlagExperienceInviteCardFollowInviter
        or not a1.referredByPlayerId then
        nil
    else
        tonumber(a1.referredByPlayerId)
    v2.referralPage = ChatInviteCard
    local v3 = fromParams(v2)

    leaveCurrentExperience()
    ExperienceService:LaunchExperience(v3, ChatInviteCard, v1)
end