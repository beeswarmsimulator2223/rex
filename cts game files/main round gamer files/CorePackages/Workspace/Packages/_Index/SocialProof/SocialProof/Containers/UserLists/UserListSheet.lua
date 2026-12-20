-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialProof.SocialProof.Containers.UserLists.UserListSheet
-- Decompile time: 4.91 ms

local Parent = script:FindFirstAncestor("SocialProof").Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local NavigateBack = require(Parent.NavigationRodux).Thunks.NavigateBack
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local UserList = require(Parent.UserList)
local VerticalUserList = UserList.VerticalUserList.VerticalUserList
local EntityType = UserList.Enums.EntityType
local Foundation = require(Parent.Foundation)
local Button = Foundation.Button
local View = Foundation.View
local Text = Foundation.Text
local Sheet = Foundation.Sheet
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local u50 = {0.55, 1}

return function(a1)
    -- Line: 35
    -- upvalues: useDispatch (val), React (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateBack (val), useLocalization (val), EntityType (val), Sheet (val), u50 (val), View (val)
    -- upvalues: Text (val), VerticalUserList (val), Button (val)
    -- types: a1: table
    local u2 = useDispatch()
    local v1 = {u2}
    local v2 = React.useCallback(
        function()
            -- Line: 38
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u2 (val), NavigateBack (upval)
            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.back(true)
                return
            end

            u2(NavigateBack(true))
        end,
        v1
    )
    local v3 = useLocalization({showMore = "Feature.Friends.Action.ShowMore"})
    local useMemo = React.useMemo
    local v4 = {a1.users}
    v1 = useMemo(
        function() -- Line: 50; upvalues: a1 (val), EntityType (upval)
            local v1 = {}

            for i, v in ipairs(a1.users) do
                table.insert(
                    v1,
                    {id = tostring(v), type = EntityType.User}
                )
            end

            return v1
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v5 = {a1.onUserSelected}
    local v6 = useCallback_2(
        function(a1_2) -- Line: 58; upvalues: a1 (val); types: a1_2: string
            if a1.onUserSelected then
                a1.onUserSelected(a1_2)
            end
        end,
        v5
    )
    local createElement = React.createElement
    local Root = Sheet.Root
    local v7 = {
        Header = React.createElement(
            Sheet.Header,
            {hasCloseAffordance = true},
            {
                Title = if not a1.title then
                    nil
                else
                    React.createElement(
                        View,
                        {tag = "align-x-left size-full auto-y"},
                        {
                            TitleText = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy text-heading-small text-align-x-left content-emphasis",
                                    Text = a1.title,
                                }
                            ),
                        }
                    ),
            }
        ),
    }
    local createElement_5 = React.createElement
    local Content = Sheet.Content
    local v8 = {}
    local createElement_6 = React.createElement
    local v9 = {
        UserList = React.createElement(
            VerticalUserList,
            {
                layoutOrder = 1,
                entities = v1,
                onRowSelected = v6,
                initialRowCount = #a1.users,
            }
        ),
    }
    v9.ShowMoreButton = if not a1.hasMore or not a1.onLoadMore then
        nil
    else
        React.createElement(
            Button,
            {LayoutOrder = 2, onActivated = a1.onLoadMore, text = v3.showMore}
        )
    v8.ListContainer = createElement_6(
        View,
        {tag = "size-full auto-y padding-y-large"},
        v9
    )
    v7.Content = createElement_5(Content, nil, v8)

    return createElement(
        Root,
        {preferCenterSheet = true, onClose = v2, snapPoints = u50},
        v7
    )
end