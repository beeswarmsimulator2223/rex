-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobbyRegroupRow
-- Decompile time: 9.18 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local Logger = require(Squads.Logger)
local dependencies = require(Squads.dependencies)
local React = dependencies.React
local Foundation = dependencies.Foundation
local useLocalization = dependencies.Hooks.useLocalization
local useSelector = dependencies.Hooks.useSelector
local useDispatch = dependencies.Hooks.useDispatch
local useCurrentSquadId = require(Parent.SquadsCore.Hooks).useCurrentSquadId
local ButtonSize = Foundation.Enums.ButtonSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local Image = Foundation.Image
local Enums = require(Parent.SquadsCore.Enums)
local getRbxthumbWithTypeSizeAndOptions = require(Parent.UserLib).Utils.getRbxthumbWithTypeSizeAndOptions
local Constants = require(Parent.UserLib).Utils.Constants
local CreateExperienceInvite = require(Squads.Thunks.CreateExperienceInvite)
local useIsExperienceInviteRetryBlocked = require(Parent.SquadsCore.Hooks).useIsExperienceInviteRetryBlocked
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadToastActionsAndStates = Enums.SquadToastActionsAndStates
local SquadExperienceInviteSource = Enums.SquadExperienceInviteSource
local SquadRegroupEntryPoint = Enums.SquadRegroupEntryPoint
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local u75 = game:DefineFastFlag("RegroupTextTruncationFix", false)
local FFlagSquadsEnableFoundationTestIds = require(Squads.Flags.FFlagSquadsEnableFoundationTestIds)
local FFlagUseSignalsForSquadExperienceInvite = dependencies.SharedFlags.FFlagUseSignalsForSquadExperienceInvite
local GetSquadExperienceInviteStore = require(Parent.SquadsCore.Stores).GetSquadExperienceInviteStore
local useSignalState = require(Parent.SignalsReact).useSignalState
local useGetPresenceByUserId = (require(Parent.FriendsCommon)).Hooks.useGetPresenceByUserId

return function(a1)
    -- Line: 43
    -- upvalues: useDispatch (val), React (val), SquadExternalContractContext (val), useLocalization (val)
    -- upvalues: FFlagUseSignalsForSquadExperienceInvite (val), useSignalState (val)
    -- upvalues: GetSquadExperienceInviteStore (val), useSelector (val), useCurrentSquadId (val)
    -- upvalues: useIsExperienceInviteRetryBlocked (val), useGetPresenceByUserId (val)
    -- upvalues: getRbxthumbWithTypeSizeAndOptions (val), Constants (val), Foundation (val)
    -- upvalues: FFlagSquadsEnableFoundationTestIds (val), Image (val), u75 (val), ButtonSize (val), ButtonVariant (val)
    -- upvalues: Logger (val), CreateExperienceInvite (val), SquadExperienceInviteSource (val), EventNames (val)
    -- upvalues: RbxAnalyticsService (val), SquadToastActionsAndStates (val), SquadRegroupEntryPoint (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u6 = React.useContext(SquadExternalContractContext)
    local v1 = useLocalization({
        Title = "Notifications.SquadRegroupPrompt.ToastLabel.ContinuePlayingTogether",
        Body = "Notifications.SquadRegroupPrompt.ToastLabel.JoinANewServer",
        Join = "Notifications.SquadRegroupPrompt.ToastAction.Join",
    })
    local v2 = React.useCallback(
        function(a1) -- Line: 52
            return a1.Squad
                and a1.Squad.Squad and a1.Squad.Squad.currentExperienceInvite
        end,
        {}
    )
    local v3 = if not FFlagUseSignalsForSquadExperienceInvite then
        useSelector(v2) ~= nil
    else
        useSignalState(GetSquadExperienceInviteStore(false).getHasCurrentExperienceInvite)
    local u28 = useCurrentSquadId()
    local v4 = useIsExperienceInviteRetryBlocked(u28)
    local u37 = useGetPresenceByUserId((tostring(a1.localUserId)))
    local rootPlaceId = if not u37 then
        nil
    else
        if u37.rootPlaceId == "" then nil else u37.rootPlaceId
    local universeId = if not u37 then
        if not u37 then nil else if u37.gameId == "" then nil else u37.gameId
    else
        if u37.universeId == "" then
            if not u37 then nil else if u37.gameId == "" then nil else u37.gameId
        else
            u37.universeId
    local v5 = if universeId == nil then
        nil
    else
        getRbxthumbWithTypeSizeAndOptions(tostring(universeId), Constants.RbxthumbTypes.GameIcon, 150, false)
    local createElement = React.createElement
    local View = Foundation.View
    local v6 = {
        Thumbnail = if not v5 then
            nil
        else
            React.createElement(
                Image,
                {
                    tag = "radius-small bg-surface-100 size-1000",
                    LayoutOrder = 1,
                    Image = v5,
                    testId = if not FFlagSquadsEnableFoundationTestIds then
                        nil
                    else
                        "--social-squad-lobby-regroup-row--thumbnail",
                }
            ),
        TextContainer = React.createElement(
            Foundation.View,
            {tag = "auto-y fill col gap-xsmall align-x-left gui-object-defaults", LayoutOrder = 2},
            {
                Title = React.createElement(
                    Foundation.Text,
                    {
                        LayoutOrder = 1,
                        tag = {
                            ["auto-y text-align-x-left text-no-wrap text-title-medium content-emphasis"] = true,
                            ["size-full-0 text-truncate-end"] = u75,
                        },
                        Text = v1.Title,
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            "--social-squad-lobby-regroup-row--title",
                    }
                ),
                Body = React.createElement(
                    Foundation.Text,
                    {
                        LayoutOrder = 2,
                        tag = {
                            ["auto-y content-default text-body-medium text-align-x-left text-no-wrap gui-object-defaults"] = true,
                            ["size-full-0 text-truncate-end"] = u75,
                        },
                        Text = v1.Body,
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            "--social-squad-lobby-regroup-row--body",
                    }
                ),
            }
        ),
    }
    local createElement_6 = React.createElement
    local Button = Foundation.Button
    local v7 = {
        LayoutOrder = 3,
        text = v1.Join,
        size = ButtonSize.Medium,
        variant = ButtonVariant.Standard,
        isDisabled = v3 or v4,
        testId = if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-lobby-regroup-row--join-button",
    }
    local useCallback = React.useCallback
    local v8 = {u2, CreateExperienceInvite, rootPlaceId, u6, u28, a1.localUserId, u37}
    v7.onActivated = useCallback(
        function()
            -- Line: 125
            -- upvalues: rootPlaceId (val), Logger (upval), u2 (val), CreateExperienceInvite (upval), u6 (val)
            -- upvalues: SquadExperienceInviteSource (upval), EventNames (upval), u28 (val), a1 (val), u37 (val)
            -- upvalues: RbxAnalyticsService (upval), SquadToastActionsAndStates (upval), SquadRegroupEntryPoint (upval)
            if rootPlaceId == nil then
                Logger:warning("SquadRegroupEventReceiver: Join clicked but rootPlaceId is missing from local presence")
                return
            end

            ;(u2((CreateExperienceInvite(tostring(rootPlaceId), u6, SquadExperienceInviteSource.Regroup)))):andThen(function(a1_2)
                -- Line: 137
                -- upvalues: u6 (upval), EventNames (upval), u28 (upval), a1 (upval), u37 (upval)
                -- upvalues: RbxAnalyticsService (upval), SquadToastActionsAndStates (upval)
                -- upvalues: SquadRegroupEntryPoint (upval)
                u6.fireSquadAnalytics(
                    EventNames.SquadRegroupButtonClicked,
                    {
                        clientTimestamp = os.time(),
                        squadId = u28,
                        initiatorId = a1.localUserId,
                        gameInstanceId = u37 and u37.gameId,
                        rootPlaceId = u37 and u37.rootPlaceId,
                        placeId = u37 and u37.placeId,
                        universeId = u37 and u37.universeId,
                        playSessionId = RbxAnalyticsService:GetPlaySessionId(),
                        experienceInviteId = a1_2,
                        button = SquadToastActionsAndStates.RegroupJoin,
                        entryPoint = SquadRegroupEntryPoint.SquadLobbyButton,
                    }
                )
            end)
        end,
        v8
    )
    v6.JoinButton = createElement_6(Button, v7)

    return createElement(
        View,
        {
            tag = "align-y-center row auto-none size-full radius-medium gap-medium gui-object-defaults padding-x-xlarge padding-y-medium",
            testId = if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-lobby-regroup-row",
        },
        v6
    )
end