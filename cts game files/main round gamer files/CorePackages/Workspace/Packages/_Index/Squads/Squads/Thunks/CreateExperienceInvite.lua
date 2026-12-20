-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Thunks.CreateExperienceInvite
-- Decompile time: 11.06 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local Http = require(Parent.Http)
local LocalStorageKey = require(Parent.LocalStorage).Enums.LocalStorageKey
local Promise = require(Parent.Promise)
local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local Enums = require(Parent.SquadsCore.Enums)

require(Parent.SquadsCore.Types)

local dependencies = require(Squads.dependencies)
local Cryo = dependencies.Cryo
local NetworkingSquads = dependencies.NetworkingSquads
local RoduxSquads = dependencies.RoduxSquads
local SquadExperienceInviteSource = Enums.SquadExperienceInviteSource
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadPromptType = Enums.SquadPromptType
local encodeSquadMembers = require(Parent.SquadsCore.encodeSquadMembers)
local GetSquadExperienceInviteStore = require(Parent.SquadsCore.Stores).GetSquadExperienceInviteStore
local FFlagEncodeSquadMembersUpdated = require(Parent.SquadsCore.Flags).FFlagEncodeSquadMembersUpdated
local FFlagEnableSquadRegroupExperimentation = dependencies.SharedFlags.FFlagEnableSquadRegroupExperimentation
local FFlagUseSignalsForSquadExperienceInviteStatus = dependencies.SharedFlags.FFlagUseSignalsForSquadExperienceInviteStatus
local LuckyRecommendationExperimentation = dependencies.SocialExperiments.LuckyRecommendationExperimentation
local FFlagEnablePrivatePartyStartJoin = dependencies.SharedFlags.FFlagEnablePrivatePartyStartJoin
local SquadExperienceInviteType = Enums.SquadExperienceInviteType
local GetExperienceInviteRetryAfterStore = (require(Parent.SquadsCore.Stores)).GetExperienceInviteRetryAfterStore

local function getRetryAfterSeconds(a1) -- Line: 39
    local v1 = tonumber(if type(a1) ~= "table" then nil else a1.retryAfterSeconds)

    if v1 and not (v1 <= 0) then
        return v1
    end

    return nil
end

local u76 = nil

return function(a1, a2, a3, a4)
    -- Line: 51
    -- upvalues: FFlagEncodeSquadMembersUpdated (val), encodeSquadMembers (ref), Cryo (val), HttpService (val)
    -- upvalues: Promise (val), AppStorageService (val), LocalStorageKey (val)
    -- upvalues: FFlagUseSignalsForSquadExperienceInviteStatus (val), GetSquadExperienceInviteStore (val)
    -- upvalues: RoduxSquads (val), u76 (ref), FFlagEnableSquadRegroupExperimentation (val)
    -- upvalues: LuckyRecommendationExperimentation (val), SquadExperienceInviteSource (val)
    -- upvalues: FFlagEnablePrivatePartyStartJoin (val), SquadExperienceInviteType (val), NetworkingSquads (val)
    -- upvalues: EventNames (val), Http (val), GetExperienceInviteRetryAfterStore (val), SquadPromptType (val)
    -- types: a1: string, a3: string?
    return function(a1_2)
        -- Line: 52
        -- upvalues: FFlagEncodeSquadMembersUpdated (upval), encodeSquadMembers (upval), Cryo (upval)
        -- upvalues: HttpService (upval), Promise (upval), AppStorageService (upval), LocalStorageKey (upval)
        -- upvalues: FFlagUseSignalsForSquadExperienceInviteStatus (upval), GetSquadExperienceInviteStore (upval)
        -- upvalues: RoduxSquads (upval), u76 (upval), a1 (val), FFlagEnableSquadRegroupExperimentation (upval)
        -- upvalues: LuckyRecommendationExperimentation (upval), a3 (val), SquadExperienceInviteSource (upval)
        -- upvalues: FFlagEnablePrivatePartyStartJoin (upval), a4 (val), SquadExperienceInviteType (upval)
        -- upvalues: NetworkingSquads (upval), a2 (val), EventNames (upval), Http (upval)
        -- upvalues: GetExperienceInviteRetryAfterStore (upval), SquadPromptType (upval)
        local v1 = a1_2:getState()
        local Squad = v1.Squad
            and v1.Squad.Squad and v1.Squad.Squad.currentSquad
        local squadId = Squad

        if squadId then
            squadId = Squad.squadId
        end

        local parentChannelId = Squad

        if parentChannelId then
            parentChannelId = Squad.parentChannelId
        end

        local members = if not Squad then {} else if not Squad.members then {} else Squad.members

        if not FFlagEncodeSquadMembersUpdated then
            function encodeSquadMembers(a1) -- Line: 62; upvalues: Cryo (upval), members (val), HttpService (upval)
                local u7 = (Cryo.List.map(
                    members,
                    function(a1) -- Line: 63
                        return a1.userId
                    end
                ))
                local success, err = pcall(function() -- Line: 67; upvalues: HttpService (upval), u7 (ref)
                    return HttpService:JSONEncode(u7)
                end)

                if success then
                    return err
                end

                return "[]"
            end
        end

        local u26 = encodeSquadMembers(members)

        if not squadId then
            return Promise.resolve()
        end

        local success, err = pcall(function()
            -- Line: 85
            -- upvalues: AppStorageService (upval), LocalStorageKey (upval)
            return AppStorageService:GetItem(LocalStorageKey.BrowserTrackerId)
        end)
        local u40 = if not success then "" else err

        local function updateCurrentExperienceInviteStatus(a1)
            -- Line: 90
            -- upvalues: FFlagUseSignalsForSquadExperienceInviteStatus (upval), GetSquadExperienceInviteStore (upval)
            -- upvalues: a1_2 (val), RoduxSquads (upval)
            if FFlagUseSignalsForSquadExperienceInviteStatus then
                GetSquadExperienceInviteStore(false).currentExperienceInviteStatusUpdated(a1)
                return
            end

            a1_2:dispatch(
                (RoduxSquads.Actions.CurrentExperienceInviteStatusUpdated({isExperienceInvitePending = a1}))
            )
        end

        local function CreateExperienceInvite(a1_3)
            -- Line: 100
            -- upvalues: u76 (upval), updateCurrentExperienceInviteStatus (val), squadId (val), a1 (upval), u40 (val)
            -- upvalues: FFlagEnableSquadRegroupExperimentation (upval), LuckyRecommendationExperimentation (upval)
            -- upvalues: a3 (upval), SquadExperienceInviteSource (upval), FFlagEnablePrivatePartyStartJoin (upval)
            -- upvalues: a4 (upval), SquadExperienceInviteType (upval), a1_2 (val), NetworkingSquads (upval), a2 (upval)
            -- upvalues: EventNames (upval), parentChannelId (val), u26 (val), members (val), HttpService (upval)
            -- upvalues: Http (upval), GetExperienceInviteRetryAfterStore (upval), SquadPromptType (upval)
            if u76 then
                task.cancel(u76)

                u76 = nil
            end

            updateCurrentExperienceInviteStatus(true)

            local v1 = {membershipEntityId = squadId, placeId = a1, voteIdentifier = u40}
            local Default = if FFlagEnableSquadRegroupExperimentation then
                a3 or SquadExperienceInviteSource.Default
            else
                if not LuckyRecommendationExperimentation.getLuckyRecommendationEnabled() then
                    nil
                else
                    a3 or SquadExperienceInviteSource.Default

            if Default then
                v1.source = Default
            end

            if FFlagEnablePrivatePartyStartJoin then
                v1.inviteType = a4 or SquadExperienceInviteType.PlayWithPartyInPublicServer
            end

            return ((a1_2:dispatch((NetworkingSquads.CreateExperienceInvite.API(v1)))):andThen(function(a1_2)
                -- Line: 129
                -- upvalues: a2 (upval), EventNames (upval), parentChannelId (upval), a1 (upval), u26 (upval)
                -- upvalues: members (upval), u76 (upval), updateCurrentExperienceInviteStatus (upval)
                local experienceInviteId = a1_2.responseBody.experienceInviteId
                a2.fireSquadAnalytics(
                    EventNames.SquadExperienceInviteApiCall,
                    {
                        isSuccess = true,
                        parentChannelId = parentChannelId,
                        experienceInviteId = experienceInviteId,
                        invitationPlaceId = tonumber(a1),
                        squadMembers = u26,
                        squadMembersCount = #members,
                    }
                )

                u76 = task.delay(
                    2,
                    function() -- Line: 140; upvalues: updateCurrentExperienceInviteStatus (upval), u76 (upval)
                        updateCurrentExperienceInviteStatus(false)

                        u76 = nil
                    end
                )

                return experienceInviteId
            end)):catch(function(a1_4)
                -- Line: 146
                -- upvalues: updateCurrentExperienceInviteStatus (upval), HttpService (upval), a2 (upval)
                -- upvalues: EventNames (upval), parentChannelId (upval), a1 (upval), u26 (upval), members (upval)
                -- upvalues: Http (upval), GetExperienceInviteRetryAfterStore (upval), squadId (upval), a1_2 (upval)
                -- upvalues: a1_3 (val), SquadPromptType (upval)
                -- types: a1_4: table
                local v1
                updateCurrentExperienceInviteStatus(false)

                local Body = a1_4.Body
                local success, err = pcall(function() -- Line: 150; upvalues: HttpService (upval), Body (val)
                    return HttpService:JSONDecode(Body)
                end)
                local errorType = if not success then nil else err.errorType
                local fireSquadAnalytics = a2.fireSquadAnalytics
                local SquadExperienceInviteApiCall = EventNames.SquadExperienceInviteApiCall
                local v2 = {
                    isSuccess = false,
                    parentChannelId = parentChannelId,
                    errorMessage = errorType,
                    errorType = if not a1_4.StatusCode then nil else tostring(a1_4.StatusCode),
                    invitationPlaceId = tonumber(a1),
                    squadMembers = u26,
                    squadMembersCount = #members,
                }

                fireSquadAnalytics(SquadExperienceInviteApiCall, v2)

                if a1_4.StatusCode ~= Http.StatusCodes.CONFLICT then
                    a2.setSquadPrompt(
                        a1_2,
                        {promptType = SquadPromptType.Error}
                    )
                    return
                end

                if not success then
                    v1 = nil
                else
                    v2 = tonumber(if type(err) ~= "table" then nil else err.retryAfterSeconds)
                    v1 = if not v2 then nil else if not (v2 <= 0) then v2 else nil
                end

                if v1 then
                    GetExperienceInviteRetryAfterStore(false).block(squadId, v1)
                    return
                end

                a2.setSquadPrompt(
                    a1_2,
                    {
                        onConfirm = function() -- Line: 177; upvalues: a1_3 (upval)
                            a1_3(a1_3)
                        end,
                        promptType = SquadPromptType.InvitedToExperience,
                    }
                )
            end)
        end

        return CreateExperienceInvite(CreateExperienceInvite)
    end
end