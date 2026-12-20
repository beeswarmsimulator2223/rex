-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.SmartSuggestions.useStartPartySuggestion
-- Decompile time: 3.33 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local EventNames = require(Parent.SquadsCore.EventNames)
local useCurrentSquadId = require(Parent.SquadsCore.Hooks).useCurrentSquadId
local SquadButtonClickIntentionEnum = require(Parent.Squads.Enums).SquadButtonClickIntentionEnum
local SquadButtonSourceEnum = require(Parent.Squads.Enums).SquadButtonSourceEnum
local EnumScreens = require(AppChat.EnumScreens)

return function(a1, a2)
    -- Line: 21
    -- upvalues: useNavigation (val), useCurrentSquadId (val), React (val), SquadExternalContractContext (val)
    -- upvalues: EventNames (val), SquadButtonSourceEnum (val), SquadButtonClickIntentionEnum (val), EnumScreens (val)
    -- types: a1: string, a2: boolean
    local u3 = useNavigation()
    local v1 = useCurrentSquadId()
    local v2 = React.useContext(SquadExternalContractContext)
    local fireSquadAnalytics = v2.fireSquadAnalytics
    local u13 = v2.useParentChannelHasGroupUp(a1)
    local squadLocation = v2.squadLocation
    local u17 = a2

    if u17 then
        u17 = v1 == nil
    end

    local v3 = {u17, fireSquadAnalytics, u13, u3, squadLocation}

    return {
        canStartParty = u17,
        startParty = React.useCallback(
            function(a1)
                -- Line: 31
                -- upvalues: u17 (val), fireSquadAnalytics (val), EventNames (upval), SquadButtonSourceEnum (upval)
                -- upvalues: squadLocation (val), u13 (val), SquadButtonClickIntentionEnum (upval), u3 (val)
                -- upvalues: EnumScreens (upval)
                -- types: a1: string
                if not u17 then
                    return
                end

                local EnterSquadButtonPressed = EventNames.EnterSquadButtonPressed
                local v1 = {
                    conversationId = a1,
                    squadButtonSource = SquadButtonSourceEnum.ChatConversationSmartSuggestion,
                    squadLocation = squadLocation,
                }
                local Join = if not u13 then
                    SquadButtonClickIntentionEnum.Create
                else
                    SquadButtonClickIntentionEnum.Join
                v1.userIntention = Join

                fireSquadAnalytics(EnterSquadButtonPressed, v1)

                u3.navigate(
                    EnumScreens.SquadLobby,
                    {conversationId = a1}
                )
            end,
            v3
        ),
    }
end