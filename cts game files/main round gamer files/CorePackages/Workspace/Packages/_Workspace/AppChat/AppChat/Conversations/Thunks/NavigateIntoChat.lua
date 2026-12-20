-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.NavigateIntoChat
-- Decompile time: 4.17 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local NavigateIntoChat = require(AppChat.Actions.NavigateIntoChat)
local NavigateToRoute = require(Parent.NavigationRodux).Thunks.NavigateToRoute
local AppPage = require(Parent.RobloxAppEnums).AppPage
local getFFlagEnableStandaloneAppChat = require(AppChat.Flags.getFFlagEnableStandaloneAppChat)
local EnumScreens = require(AppChat.EnumScreens)
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local u35 = {}
u35[1] = {name = AppPage.Chat}

return function(a1, a2)
    -- Line: 26
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), u35 (val), NavigateToRoute (val)
    -- upvalues: NavigateIntoChat (val), getFFlagEnableStandaloneAppChat (val), EnumScreens (val)
    -- types: a1: table, a2: boolean
    return function(a1_2)
        -- Line: 27
        -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u35 (upval), a2 (val)
        -- upvalues: NavigateToRoute (upval), NavigateIntoChat (upval), getFFlagEnableStandaloneAppChat (upval)
        -- upvalues: EnumScreens (upval), a1 (val)
        if not FFlagSignalsNavP3Dispatch then
            a1_2:dispatch((NavigateToRoute(u35, a2)))
        else
            NavigationCommands.to(NavigationCommands.fromLegacyPage(u35[#u35]), a2)
        end

        local v1 = NavigateIntoChat
        local v2 = {}
        local ChatConversation = if not getFFlagEnableStandaloneAppChat() then
            EnumScreens.RoactChat
        else
            EnumScreens.ChatConversation
        v2.screen = ChatConversation
        v2.params = a1
        v1 = v1(v2)

        a1_2:dispatch(v1)
    end
end