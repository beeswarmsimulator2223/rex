-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.Card.ConnectButton
-- Decompile time: 4.87 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local InputSize = Foundation.Enums.InputSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local IconButton = Foundation.IconButton
local View = Foundation.View
local PersonButtonConfigs = require(PeopleReactView.Configs.PersonButtonConfigs)
local useGetPeopleService = require(PeopleReactView.Hooks.useGetPeopleService)

return React.memo(function(a1)
    -- Line: 28
    -- upvalues: useGetPeopleService (val), PersonButtonConfigs (val), React (val), SignalsReact (val), IconName (val)
    -- upvalues: IconVariant (val), View (val), StateLayerAffordance (val), IconButton (val), ButtonVariant (val)
    -- upvalues: InputSize (val)
    -- types: a1: table
    local FriendStatusStore = useGetPeopleService("FriendStatusStore")
    local Constants = useGetPeopleService("Constants")
    local u10 = PersonButtonConfigs(a1.person.UserId)
    local useMemo = React.useMemo
    local v1 = {u10, Constants.PERSON_BUTTONS.ADD_FRIEND}
    local u18 = useMemo(
        function() -- Line: 34; upvalues: u10 (val), Constants (val)
            return u10[Constants.PERSON_BUTTONS.ADD_FRIEND]
        end,
        v1
    )
    local u25 = SignalsReact.useSignalState(FriendStatusStore.getFriendStatus(a1.person.UserId))
    local u32 = SignalsReact.useSignalState(FriendStatusStore.getIsFriendButtonGrayedOut(a1.person.UserId))
    local v2 = {u25, u32}
    local v3 = React.useMemo(
        function() -- Line: 42; upvalues: u25 (val), IconName (upval), IconVariant (upval), u32 (val)
            if u25 then
                return {name = IconName.PersonCheck, variant = IconVariant.Filled}
            end

            if u32 then
                return {name = IconName.Clock, variant = IconVariant.Filled}
            end

            return {name = IconName.PersonPlus, variant = IconVariant.Regular}
        end,
        v2
    )
    local v4 = SignalsReact.useSignalState(FriendStatusStore.getIsFriendButtonDisabled(a1.person.UserId))
    local useCallback = React.useCallback
    local v5 = {u18.onActivated, Constants.ANALYTICS.ENTRY_POINT.PEOPLE_CARD}
    v2 = useCallback(
        function() -- Line: 63; upvalues: u18 (val), Constants (val)
            u18.onActivated(Constants.ANALYTICS.ENTRY_POINT.PEOPLE_CARD)
        end,
        v5
    )
    local createElement = React.createElement
    local v6 = {
        tag = "auto-xy",
        LayoutOrder = a1.layoutOrder,
        stateLayer = {affordance = StateLayerAffordance.None},
        onStateChanged = a1.onStateChanged,
    }
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {icon = v3}
    local Utility = if not v4 then ButtonVariant.Standard else ButtonVariant.Utility
    v8.variant = Utility
    local size = a1.size or InputSize.Medium
    v8.size = size
    v8.isDisabled = v4
    v8.Visible = u18.shouldShow()
    v8.onActivated = v2
    v7.ConnectButton = createElement_2(IconButton, v8)

    return createElement(View, v6, v7)
end)