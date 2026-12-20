-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiToggleExperienceVoteAction
-- Decompile time: 10.68 ms

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local DataHydration = require(Parent.DataHydration)
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local Foundation = require(Parent.Foundation)
local Game = DataHydration.Game
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getSduiClientPageScope = SduiCoreSystem.getSduiClientPageScope
local gameVote = DiscoveryAnalytics.Events.gameVote
local getSduiPageEntrySnackbarStore = (require(Parent.SduiSharedUtilities)).getSduiPageEntrySnackbarStore
local GetFFlagEdpPlayerFeedbackEnabled = SharedFlags.GetFFlagEdpPlayerFeedbackEnabled
local FFlagLuaAppAddUniverseIdToEngagementEvents = SharedFlags.FFlagLuaAppAddUniverseIdToEngagementEvents

local function convertBooleanToVoteForAnalytics(a1) -- Line: 28; types: a1: boolean?
    if a1 == true then
        return "UpVoted"
    end

    if a1 == false then
        return "DownVoted"
    end

    return "NotVoted"
end

return function(a1, a2, a3, a4)
    -- Line: 38
    -- upvalues: SduiErrorType (val), SduiActionType (val), Game (val), Players (val), gameVote (val)
    -- upvalues: FFlagLuaAppAddUniverseIdToEngagementEvents (val), GetFFlagEdpPlayerFeedbackEnabled (val)
    -- upvalues: getSduiClientPageScope (val), Signals (val), getSduiPageEntrySnackbarStore (val), Foundation (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing action params", name = SduiActionType.ToggleExperienceVote},
            a3.appPage
        )
        return
    end

    local universeId = actionParams.universeId
    local voteDirection = actionParams.voteDirection
    local placeId = actionParams.placeId

    if universeId ~= nil
        and typeof(universeId) == "string"
        and voteDirection ~= nil
        and typeof(voteDirection) == "boolean" then
        local v1 = actionParams.ctx or ""
        local v2 = Game.getVotesStore(false)
        local v3 = v2.getUserVote(universeId).data(false)
        local userVote = if not v3 then nil else v3.userVote
        local v4 = voteDirection

        if userVote == voteDirection then
            v4 = nil
        end

        gameVote(
            {
                uid = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId),
                placeId = tostring(placeId),
                vote = if v4 ~= true then if v4 ~= false then "NotVoted" else "DownVoted" else "UpVoted",
                prevVote = if userVote ~= true then if userVote ~= false then "NotVoted" else "DownVoted" else "UpVoted",
                targetId = if not FFlagLuaAppAddUniverseIdToEngagementEvents then nil else universeId,
            },
            v1
        )

        if GetFFlagEdpPlayerFeedbackEnabled() and placeId then
            Game.getUserVoteFeedbackMetadataStore(false).clearItem(placeId)

            if a3.configKey then
                getSduiClientPageScope(a3.configKey).set("showPlayerFeedback", false)
            end
        end

        local u141 = v2.updateUserVote(universeId, v4)
        local u142 = {}
        u142.dispose = Signals.createEffect(function(a1)
            -- Line: 106
            -- upvalues: u141 (val), a3 (val), getSduiPageEntrySnackbarStore (upval), Foundation (upval)
            -- upvalues: GetFFlagEdpPlayerFeedbackEnabled (upval), placeId (val), Game (upval)
            -- upvalues: getSduiClientPageScope (upval), u142 (val)
            local v1 = u141(a1)

            if v1 == nil then
                return
            end

            if v1.type == "error" then
                local configKey = a3.configKey

                if configKey then
                    local v2 = "Feature.Toast.VoteError.Default"
                    local reasonForNotVoteable = v1.reasonForNotVoteable

                    if reasonForNotVoteable == "PlayGame" then
                        v2 = "Feature.Toast.VoteError.PlayGame"
                    elseif reasonForNotVoteable == "FloodCheckThresholdMet" then
                        v2 = "Feature.Toast.VoteError.FloodCheckThresholdMet"
                    elseif reasonForNotVoteable == "AssetNotVoteable" then
                        v2 = "Feature.Toast.VoteError.AssetNotVoteable"
                    end

                    local v3 = a3.dependencies.localization:Format(v2)
                    ;(getSduiPageEntrySnackbarStore()).show(
                        configKey,
                        {
                            title = v3,
                            icon = Foundation.Enums.IconName.TriangleExclamation,
                        }
                    )
                end
            elseif v1.type == "success" then
                local userVote = v1.userVote

                if GetFFlagEdpPlayerFeedbackEnabled() and userVote ~= nil and placeId then
                    Game.getUserVoteFeedbackMetadataStore(false).getAndFetchUserVoteFeedbackMetadata(placeId)

                    if a3.configKey then
                        getSduiClientPageScope(a3.configKey).set("showPlayerFeedback", true)
                    end
                end
            end

            local dispose = u142.dispose

            if dispose then
                dispose()

                u142.dispose = nil
            end
        end)

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            message = "Missing universeId or voteDirection",
            name = SduiActionType.ToggleExperienceVote,
        },
        a3.appPage
    )
end