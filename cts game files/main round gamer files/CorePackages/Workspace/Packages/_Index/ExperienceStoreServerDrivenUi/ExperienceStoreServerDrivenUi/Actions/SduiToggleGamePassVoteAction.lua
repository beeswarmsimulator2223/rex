-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Actions.SduiToggleGamePassVoteAction
-- Decompile time: 5.23 ms

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local DataHydration = require(Parent.DataHydration)
local Foundation = require(Parent.Foundation)
local Signals = require(Parent.Signals)
local getSduiPageEntrySnackbarStore = require(Parent.SduiSharedUtilities).getSduiPageEntrySnackbarStore
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local FFlagGameItemDetailsHideErrorSnackbarIcon = require(ExperienceStoreServerDrivenUi.Flags.FFlagGameItemDetailsHideErrorSnackbarIcon)
local FFlagGameItemDetailsBuyGamePassVoteMessage = require(ExperienceStoreServerDrivenUi.Flags.FFlagGameItemDetailsBuyGamePassVoteMessage)
local u33 = {FloodCheckThresholdMet = "Feature.Toast.VoteError.FloodCheckThresholdMet"}

if FFlagGameItemDetailsBuyGamePassVoteMessage then
    u33.BuyGamePass = "Feature.VotingPanel.Label.BuyGamePassMessage"
end

local function showVoteErrorSnackbar(a1, a2)
    -- Line: 32
    -- upvalues: u33 (val), getSduiPageEntrySnackbarStore (val), FFlagGameItemDetailsHideErrorSnackbarIcon (val)
    -- upvalues: Foundation (val), SduiErrorType (val), SduiActionType (val)
    -- types: a2: string?
    local configKey = a1.configKey

    if configKey == nil then
        return
    end

    local u6 = a2 and u33[a2] or "Feature.Toast.VoteError.NotSaved"
    local success, err = pcall(function()
        -- Line: 40
        -- upvalues: getSduiPageEntrySnackbarStore (upval), configKey (val), a1 (val), u6 (val)
        -- upvalues: FFlagGameItemDetailsHideErrorSnackbarIcon (upval), Foundation (upval)
        getSduiPageEntrySnackbarStore().show(
            configKey,
            {
                title = a1.dependencies.localization:Format(u6),
                icon = if not FFlagGameItemDetailsHideErrorSnackbarIcon then
                    Foundation.Enums.IconName.X
                else
                    nil,
            }
        )
    end)

    if not success then
        a1.dependencies.logger.reportError(
            SduiErrorType.FailedToExecuteAction,
            {name = SduiActionType.ToggleGamePassVote, message = tostring(err)},
            a1.appPage
        )
    end
end

local u42 = {}

return function(a1, a2, a3)
    -- Line: 59
    -- upvalues: SduiErrorType (val), SduiActionType (val), DataHydration (val), u42 (val), Signals (val)
    -- upvalues: showVoteErrorSnackbar (val)
    local actionParams = a1 and a1.actionParams

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.ToggleGamePassVote},
            a3.appPage
        )
        return
    end

    local gamePassId = actionParams.gamePassId
    local voteDirection = actionParams.voteDirection

    if gamePassId ~= nil and typeof(voteDirection) == "boolean" then
        local v1 = tostring(gamePassId)
        local v2 = DataHydration.Game.getGamePassVoteStore(false)
        local v3 = v2.getGamePassVote(v1).data(false)
        local u61 = v2.updateUserVote(v1, if (if not v3 then nil else v3.userVote) ~= voteDirection then voteDirection else nil, actionParams.isOwned == false)
        local u62 = {}
        local u63 = false

        local function stopWatching() -- Line: 98; upvalues: u63 (ref), u42 (upval), u62 (val)
            u63 = true
            local v1 = u42[u62]
            u42[u62] = nil

            if v1 then
                v1()
            end
        end

        local v4 = Signals.createEffect(function(a1)
            -- Line: 107
            -- upvalues: u61 (val), u63 (ref), u42 (upval), u62 (val), showVoteErrorSnackbar (upval), a3 (val)
            local v1 = u61(a1)

            if v1 == nil then
                return
            end

            u63 = true
            local v2 = u42[u62]
            u42[u62] = nil

            if v2 then
                v2()
            end

            if v1.type == "error" then
                showVoteErrorSnackbar(a3, v1.reasonForNotVoteable)
            end
        end)

        if not u63 then
            u42[u62] = v4
        else
            v4()
        end

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            message = "Missing gamePassId or voteDirection",
            name = SduiActionType.ToggleGamePassVote,
        },
        a3.appPage
    )
end