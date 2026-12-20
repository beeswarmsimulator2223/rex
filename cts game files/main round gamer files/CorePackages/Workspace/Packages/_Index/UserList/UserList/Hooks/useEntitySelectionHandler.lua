-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Hooks.useEntitySelectionHandler
-- Decompile time: 2.17 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Enums = require(UserList.Common.Enums)

require(UserList.Common.Types)

local FFlagUserListRowSelectionOriginSource = require(UserList.Flags.FFlagUserListRowSelectionOriginSource)

return function(a1, a2)
    -- Line: 25
    -- upvalues: useDispatch (val), React (val), AppPage (val), Enums (val), FFlagUserListRowSelectionOriginSource (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    -- types: a1: function?
    local u3 = useDispatch()
    return (React.useCallback(
        function(a1_2, a2_2)
            -- Line: 31
            -- upvalues: a1 (val), AppPage (upval), Enums (upval), FFlagUserListRowSelectionOriginSource (upval)
            -- upvalues: a2 (val), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u3 (val)
            -- upvalues: NavigateDown (upval)
            -- types: a1_2: string
            if a1 then
                a1(a1_2, a2_2)
                return
            end

            local v1 = {name = AppPage.ProfilePlatform, detail = a1_2}
            local v2 = {}
            local Contact = if a2_2 ~= Enums.EntityType.Contact then
                Enums.EntityType.User
            else
                Enums.EntityType.Contact
            v2.profileType = Contact
            v2.friendshipOriginSourceType = if not FFlagUserListRowSelectionOriginSource then
                nil
            else
                if not a2 then nil else a2.friendshipOriginSourceType
            v1.extraProps = v2

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u3(NavigateDown(v1))
        end,
        {a1, u3, a2 or false}
    ))
end