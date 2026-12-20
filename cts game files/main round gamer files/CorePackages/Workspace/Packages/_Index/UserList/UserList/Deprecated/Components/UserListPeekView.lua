-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Deprecated.Components.UserListPeekView
-- Decompile time: 4.58 ms

local Parent = script:FindFirstAncestor("UserList").Parent
local React = require(Parent.React)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local PeekView = require(Parent.PeekView)
local PeekViewWithTopBar = PeekView.PeekViewWithTopBar
local PeekViewState = PeekView.PeekViewState
local RoactUtils = require(Parent.RoactUtils)
local NavigateBack = require(Parent.NavigationRodux).Thunks.NavigateBack
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local UserList = require(script.Parent.UserList)
local Foundation = require(Parent.Foundation)
local Button = Foundation.Button
local useTopBarHeight = RobloxAppHooks.useTopBarHeight
local UserListPeekViewTopBar = require(script.Parent.UserListPeekViewTopBar)
local View = Foundation.View
local Text = Foundation.Text
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization

return function(a1)
    -- Line: 34
    -- upvalues: useTopBarHeight (val), useDispatch (val), React (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateBack (val), PeekViewState (val), useLocalization (val)
    -- upvalues: PeekViewWithTopBar (val), UserListPeekViewTopBar (val), View (val), Text (val), UserList (val)
    -- upvalues: Button (val)
    -- types: a1: table
    local v1 = UDim.new(0.55, 0)
    local v2 = useTopBarHeight()
    local u8 = useDispatch()
    local v3 = {u8}
    local u14 = React.useCallback(
        function()
            -- Line: 39
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u8 (val), NavigateBack (upval)
            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.back(true)
                return
            end

            u8(NavigateBack(true))
        end,
        v3
    )
    local v4 = {u14}
    local v5 = React.useCallback(
        function(a1, a2, a3) -- Line: 47; upvalues: PeekViewState (upval), u14 (val)
            if a1 == PeekViewState.Closed then
                u14()
            end
        end,
        v4
    )
    v3 = useLocalization({showMore = "Feature.Friends.Action.ShowMore"})
    local createElement = React.createElement
    local v6 = {
        briefViewContentHeight = v1,
        fullViewContentHeight = UDim.new(1, -v2),
        onViewStateChanged = v5,
        topBarHeight = v2,
    }
    v6.topBarSlot = React.createElement(
        UserListPeekViewTopBar,
        {navigateBack = u14}
    )
    local createElement_3 = React.createElement
    local v7 = {
        tag = "auto-y align-x-center col padding-top-xlarge padding-x-xlarge padding-bottom-large gap-large",
        Size = UDim2.new(1, 0, 1, -v2),
    }
    local v8 = {
        Title = if not a1.title then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "text-heading-small size-full-0 text-align-x-left content-emphasis auto-y",
                    Text = a1.title,
                }
            ),
        UserList = React.createElement(
            UserList,
            {layoutOrder = 2, userIds = a1.users, onUserSelected = a1.onUserSelected}
        ),
    }
    v8.ButtonContainer = React.createElement(
        View,
        {
            LayoutOrder = 3,
            tag = "size-full-0 auto-y align-x-center col padding-top-xlarge padding-x-xlarge padding-bottom-large gap-large",
        },
        {
            ShowMoreButton = if not a1.hasMore or not a1.onLoadMore then
                nil
            else
                React.createElement(
                    Button,
                    {onActivated = a1.onLoadMore, text = v3.showMore}
                ),
        }
    )
    v6.contentSlot = createElement_3(View, v7, v8)

    return createElement(PeekViewWithTopBar, v6)
end