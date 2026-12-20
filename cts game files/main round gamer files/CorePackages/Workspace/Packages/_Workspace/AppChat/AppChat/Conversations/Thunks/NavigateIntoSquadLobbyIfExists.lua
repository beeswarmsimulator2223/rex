-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.NavigateIntoSquadLobbyIfExists
-- Decompile time: 8.34 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local NavigateIntoChat = require(AppChat.Actions.NavigateIntoChat)
local Thunks = require(Parent.NavigationRodux).Thunks
local AppPage = require(Parent.RobloxAppEnums).AppPage
local EnumScreens = require(AppChat.EnumScreens)
local NetworkingSquads = require(Parent.SquadsCore.Http).NetworkingSquads
local getDeepValue2 = require(AppChat.Utils.getDeepValue2)
local FFlagEnableSquadDeeplinkWithChatId = require(Parent.SharedFlags).FFlagEnableSquadDeeplinkWithChatId
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local u43 = {}
u43[1] = {name = AppPage.Chat}

return function(a1, a2)
    -- Line: 32
    -- upvalues: FFlagEnableSquadDeeplinkWithChatId (val), getDeepValue2 (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), u43 (val), Thunks (val), NavigateIntoChat (val), EnumScreens (val)
    -- upvalues: NetworkingSquads (val)
    -- types: a1: table, a2: boolean
    return function(a1_2)
        -- Line: 33
        -- upvalues: FFlagEnableSquadDeeplinkWithChatId (upval), a1 (val), getDeepValue2 (upval)
        -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u43 (upval), a2 (val)
        -- upvalues: Thunks (upval), NavigateIntoChat (upval), EnumScreens (upval), NetworkingSquads (upval)
        -- types: a1_2: table
        local conversationId = if not FFlagEnableSquadDeeplinkWithChatId then nil else a1.conversationId
        local u8 = nil
        local v1 = a1_2:getState()
        local v2 = getDeepValue2(v1, "Squad.Squad.currentSquad")
        local u22 = v2 and v2.squadId
        local u29 = if not FFlagEnableSquadDeeplinkWithChatId then
            nil
        else
            function()
                -- Line: 42
                -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u43 (upval), a2 (upval)
                -- upvalues: a1_2 (val), Thunks (upval), conversationId (ref), u8 (ref), NavigateIntoChat (upval)
                -- upvalues: EnumScreens (upval), u22 (ref)
                local v1

                if not FFlagSignalsNavP3Dispatch then
                    v1 = a2
                    a1_2:dispatch((Thunks.NavigateToRoute(u43, v1)))
                else
                    NavigationCommands.to(NavigationCommands.fromLegacyPage(u43[#u43]), a2)
                end

                if conversationId and conversationId ~= "" then
                    if u8 and u8 ~= "" then
                        local v2 = NavigateIntoChat
                        local v3 = {screen = EnumScreens.SquadLobby}
                        v1 = {conversationId = conversationId}
                        v1.squadId = if not u22 then nil else if u22 == u8 then nil else u8
                        v3.params = v1
                        v2 = v2(v3)

                        a1_2:dispatch(v2)

                        return
                    end

                    a1_2:dispatch(
                        (NavigateIntoChat({
                            screen = EnumScreens.ChatConversation,
                            params = {conversationId = conversationId},
                        }))
                    )
                end
            end

        if not FFlagEnableSquadDeeplinkWithChatId then
            ((a1_2:dispatch(
                (NetworkingSquads.GetSquadFromSquadId.API({squadId = a1.partyId}))
            )):andThen(function(a1_3)
                -- Line: 91
                -- upvalues: getDeepValue2 (upval), u22 (ref), a1 (upval), FFlagSignalsNavP3Dispatch (upval)
                -- upvalues: NavigationCommands (upval), u43 (upval), a2 (upval), a1_2 (val), Thunks (upval)
                -- upvalues: NavigateIntoChat (upval), EnumScreens (upval)
                if getDeepValue2(a1_3, "responseBody.groupUp.parentChannelId") then
                    local v1 = {conversationId = a1_3.responseBody.groupUp.parentChannelId}
                    v1.squadId = if not u22 then
                        nil
                    else
                        if u22 == a1.partyId then nil else a1.partyId

                    if not FFlagSignalsNavP3Dispatch then
                        local v2 = a2
                        a1_2:dispatch((Thunks.NavigateToRoute(u43, v2)))
                    else
                        NavigationCommands.to(NavigationCommands.fromLegacyPage(u43[#u43]), a2)
                    end

                    a1_2:dispatch(
                        (NavigateIntoChat({screen = EnumScreens.SquadLobby, params = v1}))
                    )
                end
            end)):catch(function(a1) -- Line: 110
            end)
        elseif not a1.partyId or a1.partyId == "" then
            u29()
        else
            ((a1_2:dispatch(
                (NetworkingSquads.GetSquadFromSquadId.API({squadId = a1.partyId}))
            )):andThen(function(a1_2)
                -- Line: 74
                -- upvalues: getDeepValue2 (upval), u8 (ref), a1 (upval), conversationId (ref), u29 (val)
                if getDeepValue2(a1_2, "responseBody.groupUp.parentChannelId") then
                    u8 = a1.partyId
                    conversationId = a1_2.responseBody.groupUp.parentChannelId
                end

                u29()
            end)):catch(function(a1) -- Line: 82; upvalues: u29 (val)
                u29()
            end)
        end
    end
end