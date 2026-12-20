-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.Card.CardDetails
-- Decompile time: 10.17 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local GuiService = game:GetService("GuiService")
local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local formatUsername = require(Parent.UserProfiles).Formatters.formatUsername
local Foundation = require(Parent.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local ControlState = Foundation.Enums.ControlState
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local InputSize = Foundation.Enums.InputSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local View = Foundation.View
local ConnectButton = require(PeopleReactView.Components.Card.ConnectButton)
local PersonButtonConfigs = require(PeopleReactView.Configs.PersonButtonConfigs)
local useGetPeopleService = require(PeopleReactView.Hooks.useGetPeopleService)
local useInExperienceCombinedName = require(PeopleReactView.Hooks.useInExperienceCombinedName)
local useIsComponentInputEnded = require(PeopleReactView.Hooks.useIsComponentInputEnded)
local EngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local SharedFlags = require(Parent.SharedFlags)
local FFlagAddIEMProfilePage = SharedFlags.FFlagAddIEMProfilePage
local FFlagSideSheetOpenPeoplePage = SharedFlags.FFlagSideSheetOpenPeoplePage

return React.memo(function(a1)
    -- Line: 47
    -- upvalues: React (val), FFlagAddIEMProfilePage (val), useGetPeopleService (val), useInExperienceCombinedName (val)
    -- upvalues: useIsComponentInputEnded (val), ControlState (val), FFlagSideSheetOpenPeoplePage (val)
    -- upvalues: PersonButtonConfigs (val), SignalsReact (val), IconName (val), IconVariant (val), EngineFeature (val)
    -- upvalues: RbxAnalyticsService (val), GuiService (val), ConnectButton (val), View (val)
    -- upvalues: StateLayerAffordance (val), IconButton (val), ButtonVariant (val), InputSize (val), Text (val)
    -- upvalues: formatUsername (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = React.useRef(nil)
    local PeopleAnalyticsManager = if not FFlagAddIEMProfilePage then
        nil
    else
        useGetPeopleService("PeopleAnalyticsManager")
    local SettingsHubService = if not FFlagAddIEMProfilePage then
        nil
    else
        useGetPeopleService("SettingsHubService")
    local v5 = useInExperienceCombinedName(a1.person.UserId, a1.person.DisplayName)
    local v6 = useIsComponentInputEnded(v4)
    local v7, u32 = React.useState(false)
    local v8 = React.useCallback(
        function(a1) -- Line: 63; upvalues: u32 (val), ControlState (upval)
            local v1 = true

            if a1 ~= ControlState.Hover then
                v1 = a1 == ControlState.Pressed
            end

            u32(v1)
        end,
        {}
    )
    local u59 = nil
    local v9 = nil
    local v10 = nil
    local v11 = nil

    if not FFlagSideSheetOpenPeoplePage then
        local FriendStatusStore = useGetPeopleService("FriendStatusStore")
        local Constants = useGetPeopleService("Constants")
        local u52 = PersonButtonConfigs(a1.person.UserId)
        v3 = {u52}
        u59 = React.useMemo(
            function() -- Line: 74; upvalues: u52 (val), Constants (val)
                return u52[Constants.PERSON_BUTTONS.ADD_FRIEND]
            end,
            v3
        )
        local u66 = SignalsReact.useSignalState(FriendStatusStore.getFriendStatus(a1.person.UserId))
        local u73 = SignalsReact.useSignalState(FriendStatusStore.getIsFriendButtonGrayedOut(a1.person.UserId))
        local v12 = {u66, u73}
        v9 = React.useMemo(
            function() -- Line: 82; upvalues: u66 (val), IconName (upval), IconVariant (upval), u73 (val)
                if u66 then
                    return {name = IconName.PersonCheck, variant = IconVariant.Filled}
                end

                if u73 then
                    return {name = IconName.Clock, variant = IconVariant.Filled}
                end

                return {name = IconName.PersonPlus, variant = IconVariant.Regular}
            end,
            v12
        )
        v10 = SignalsReact.useSignalState(FriendStatusStore.getIsFriendButtonDisabled(a1.person.UserId))
        local useCallback_2 = React.useCallback
        v12 = {u59.onActivated}
        v11 = useCallback_2(
            function() -- Line: 104; upvalues: u59 (ref), Constants (val)
                u59.onActivated(Constants.ANALYTICS.ENTRY_POINT.PEOPLE_CARD)
            end,
            v12
        )
    end

    local v13 = if not FFlagAddIEMProfilePage then
        nil
    else
        React.useCallback(
            function()
                -- Line: 110
                -- upvalues: SettingsHubService (val), a1 (val), EngineFeature (upval), RbxAnalyticsService (upval)
                -- upvalues: PeopleAnalyticsManager (val), GuiService (upval)
                local u2 = SettingsHubService.hubRef()

                if u2 then
                    u2:SwitchToReactPage(
                        u2.PlayerProfilePage,
                        {
                            userId = a1.person.UserId,
                            inspectAvatar = function()
                                -- Line: 115
                                -- upvalues: EngineFeature (upval), RbxAnalyticsService (upval)
                                -- upvalues: PeopleAnalyticsManager (upval), GuiService (upval), a1 (upval), u2 (val)
                                PeopleAnalyticsManager:trackInspectButton(game.GameId, if not EngineFeature then nil else RbxAnalyticsService:GetPlaySessionId(), "player_profile")
                                GuiService:InspectPlayerFromUserIdWithCtx(a1.person.UserId, "playerProfile")
                                u2:SetVisibility(false)
                            end,
                            closePage = function() -- Line: 124; upvalues: u2 (val)
                                u2:CloseReactPage()
                            end,
                        }
                    )
                end
            end,
            {}
        )

    if not FFlagSideSheetOpenPeoplePage then
        local createElement_2 = React.createElement
        v2 = {
            LayoutOrder = 2,
            AutomaticSize = Enum.AutomaticSize.XY,
            stateLayer = {affordance = StateLayerAffordance.None},
            onStateChanged = v8,
        }
        v3 = {}
        local createElement_3 = React.createElement
        local v14 = {icon = v9}
        local Utility = if not v10 then ButtonVariant.Standard else ButtonVariant.Utility
        v14.variant = Utility
        v14.size = InputSize.Medium
        v14.isDisabled = v10
        v14.Visible = u59.shouldShow()
        v14.onActivated = v11
        v3.ConnectButton = createElement_3(IconButton, v14)
        v1 = createElement_2(View, v2, v3)
    else
        v1 = if not a1.isCompactCardLayout then
            React.createElement(
                ConnectButton,
                {layoutOrder = 2, person = a1.person, onStateChanged = v8}
            )
        else
            nil
    end

    local createElement_4 = React.createElement
    v2 = {tag = "row size-full-1400 align-y-center padding-x-small radius-medium"}
    v2.LayoutOrder = a1.layoutOrder
    v3 = {}
    local Background = if v7 then
        StateLayerAffordance.None
    else
        if not v6 then StateLayerAffordance.Background else StateLayerAffordance.None
    v3.affordance = Background
    v2.stateLayer = v3
    v2.onActivated = if not FFlagAddIEMProfilePage then nil else v13
    v2.ref = v4

    return (createElement_4(
        View,
        v2,
        {
            NameContainer = React.createElement(
                View,
                {tag = "col fill auto-y", LayoutOrder = 1},
                {
                    Name = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y content-emphasis text-title-medium text-align-x-left text-truncate-end padding-right-small",
                            LayoutOrder = 1,
                            Text = v5,
                        }
                    ),
                    Handle = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y content-default text-body-medium text-align-x-left text-truncate-end padding-right-small",
                            LayoutOrder = 2,
                            Text = formatUsername(a1.person.Name),
                        }
                    ),
                }
            ),
            ConnectButtonBackground = v1,
        }
    ))
end)