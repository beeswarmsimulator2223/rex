-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.NavigateIntoSquadLobby
-- Decompile time: 4.26 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local NavigateIntoChat = require(AppChat.Actions.NavigateIntoChat)
local NavigateToRoute = require(Parent.NavigationRodux).Thunks.NavigateToRoute
local AppPage = require(Parent.RobloxAppEnums).AppPage
local EnumScreens = require(AppChat.EnumScreens)
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local u31 = {}
u31[1] = {name = AppPage.Chat}

return function(a1, a2)
    -- Line: 23
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), u31 (val), NavigateToRoute (val)
    -- upvalues: NavigateIntoChat (val), EnumScreens (val)
    -- types: a1: table, a2: boolean
    return function(a1_2)
        -- Line: 24
        -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u31 (upval), a2 (val)
        -- upvalues: NavigateToRoute (upval), NavigateIntoChat (upval), EnumScreens (upval), a1 (val)
        if not FFlagSignalsNavP3Dispatch then
            a1_2:dispatch((NavigateToRoute(u31, a2)))
        else
            NavigationCommands.to(NavigationCommands.fromLegacyPage(u31[#u31]), a2)
        end

        a1_2:dispatch(
            (NavigateIntoChat({screen = EnumScreens.SquadLobby, params = a1}))
        )
    end
end