-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Deprecated.Components.UserList
-- Decompile time: 5.74 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local View = require(Parent.Foundation).View
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Constants = require(UserList.Common.Constants)
local UserRowWrapper = require(script.Parent.UserRowWrapper)

return function(a1)
    -- Line: 24
    -- upvalues: useDispatch (val), React (val), AppPage (val), Constants (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), View (val), UserRowWrapper (val)
    -- types: a1: table
    local u2 = useDispatch()
    local useCallback = React.useCallback
    local v1 = {a1.onUserSelected, u2}
    local u9 = useCallback(
        function(a1_2)
            -- Line: 27
            -- upvalues: a1 (val), AppPage (upval), Constants (upval), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: NavigationCommands (upval), u2 (val), NavigateDown (upval)
            -- types: a1_2: string
            if a1.onUserSelected then
                a1.onUserSelected(a1_2)
                return
            end

            local v1 = {
                name = AppPage.ProfilePlatform,
                detail = a1_2,
                extraProps = {profileType = Constants.PROFILE_TYPE},
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u2(NavigateDown(v1))
        end,
        v1
    )

    if #a1.userIds == 0 then
        return nil
    end

    local createElement = React.createElement
    local v2 = {tag = "size-full-0 auto-y col gap-large", LayoutOrder = a1.layoutOrder or 0}
    local v3 = {}
    local createElement_2 = React.createElement
    local Fragment = React.Fragment
    local useMemo = React.useMemo
    local v4 = {a1.userIds}
    local v5 = useMemo(
        function() -- Line: 58; upvalues: a1 (val), React (upval), UserRowWrapper (upval), u9 (val)
            local v1 = {}

            for i, v in ipairs(a1.userIds) do
                v1[i] = (React.createElement(
                    UserRowWrapper,
                    {userId = v, LayoutOrder = i, onActivated = u9}
                ))
            end

            return v1
        end,
        v4
    )
    v3.UserRows = createElement_2(
        Fragment,
        {},
        unpack(v5)
    )

    return createElement(View, v2, v3)
end