-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadInviteFriends.QuickStartSquadInviteFriendsContainer
-- Decompile time: 10.00 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local dependencies = require(Squads.dependencies)
local SquadButtonSourceEnum = require(Squads.Enums.SquadButtonSourceEnum)
local SquadButtonClickIntentionEnum = require(Squads.Enums.SquadButtonClickIntentionEnum)
local SharedFlags = require(Parent.SharedFlags)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local Cryo = dependencies.Cryo
local createConversation = require(Parent.SquadsCore.Thunks).createConversation
local leaveSquad = require(Parent.SquadsCore.Thunks).leaveSquad
local React = dependencies.React
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local SquadPromptType = require(Parent.SquadsCore.Enums).SquadPromptType
local useCurrentSquadParentChannelId = require(Parent.SquadsCore.Hooks).useCurrentSquadParentChannelId
local useCurrentSquadSelector = dependencies.Hooks.useCurrentSquadSelector
local useDispatch = dependencies.Hooks.useDispatch
local useLocalization = dependencies.Hooks.useLocalization
local useStore = dependencies.Hooks.useStore
local SquadInviteFriends = require(script.Parent.SquadInviteFriends)
local FFlagPartyDevAPIToRespectThirdPartySettingsEnabled = SharedFlags.FFlagPartyDevAPIToRespectThirdPartySettingsEnabled
local EventNames = require(Parent.SquadsCore.EventNames)

return function(a1)
    -- Line: 38
    -- upvalues: React (val), SquadExternalContractContext (val), useDispatch (val), useStore (val)
    -- upvalues: useCurrentSquadSelector (val), useCurrentSquadParentChannelId (val)
    -- upvalues: FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (val), useLocalUserId (val), useLocalization (val)
    -- upvalues: EventNames (val), SquadButtonSourceEnum (val), SquadButtonClickIntentionEnum (val)
    -- upvalues: createConversation (val), Cryo (val), leaveSquad (val), SquadPromptType (val), SquadInviteFriends (val)
    -- types: a1: table
    local u4 = React.useContext(SquadExternalContractContext)
    local u6 = useDispatch()
    local v1 = useStore()
    local u10 = useCurrentSquadSelector()
    local u12 = useCurrentSquadParentChannelId()
    local u15 = u4.useGetConversationFromId(u12)
    local u19 = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then
        true
    else
        u4.useIsChatEnabled()
    local v2 = useLocalUserId()
    local v3 = useLocalization({startPartyText = "Feature.Squads.Action.Start"})
    local u28 = React.useRef(false)
    local useCallback = React.useCallback
    local v4 = {a1.navigateIntoSquadLobby}
    local u35 = useCallback(
        function(a1_2) -- Line: 59; upvalues: u28 (val), a1 (val)
            u28.current = true
            a1.navigateIntoSquadLobby(a1_2)
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v5 = {
        u6,
        a1.partyAttemptId,
        a1.navigateIntoSquadLobby,
        u4.createConversation,
        u4.setSquadPrompt,
        u4.squadLocation,
        u4.fireSquadAnalytics,
        v1,
    }
    local u51 = useCallback_2(
        function(a1_2)
            -- Line: 64
            -- upvalues: u4 (val), EventNames (upval), a1 (val), SquadButtonSourceEnum (upval)
            -- upvalues: SquadButtonClickIntentionEnum (upval), u6 (val), createConversation (upval), u35 (val)
            local v1 = if #a1_2 ~= 1 then "group" else "one_to_one"
            u4.fireSquadAnalytics(
                EventNames.EnterSquadButtonPressed,
                {
                    partyAttemptId = a1.partyAttemptId,
                    squadButtonSource = SquadButtonSourceEnum.PartyQuickStartButton,
                    squadLocation = u4.squadLocation,
                    userIntention = SquadButtonClickIntentionEnum.Create,
                }
            )

            u6(
                createConversation({
                    source = "conversationCreatedFromPartyQuickStart",
                    conversationType = v1,
                    userIds = a1_2,
                    onSuccessCallback = function(a1) -- Line: 78; upvalues: u35 (upval)
                        u35(a1)
                    end,
                    squadContext = u4,
                })
            )
        end,
        v5
    )
    local useCallback_3 = React.useCallback
    local v6 = {}
    local navigateIntoSquadLobby = a1.navigateIntoSquadLobby
    local setSquadPrompt = u4.setSquadPrompt
    local squadLocation = u4.squadLocation
    v6[1] = u10
    v6[2] = u6
    v6[3] = u51
    v6[4] = u15
    v6[5] = u12
    v6[6] = navigateIntoSquadLobby
    v6[7] = setSquadPrompt
    v6[8] = squadLocation
    v6[9] = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then nil else u19
    v4 = useCallback_3(
        function(a1)
            -- Line: 94
            -- upvalues: Cryo (upval), u10 (val), u15 (val), u35 (val), u12 (val), u6 (val), leaveSquad (upval)
            -- upvalues: SquadPromptType (upval), u4 (val), u51 (val)
            -- upvalues: FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (upval), u19 (val)
            local u5 = Cryo.Dictionary.keys(a1)

            if u10 and u15.type == "one_to_one" and #u5 == 1 then
                local v1 = u5[1]

                for i, v in ipairs(u15.participants) do
                    if v == v1 then
                        u35(u12)
                        return
                    end
                end
            end

            if not u10 then
                u51(u5)
                return
            end

            local v2 = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then true else u19
            u6(
                leaveSquad(
                    SquadPromptType.JoinAnotherSquad,
                    u4.setSquadPrompt,
                    function() -- Line: 115; upvalues: u51 (upval), u5 (val)
                        u51(u5)
                    end,
                    u4.squadLocation,
                    v2
                )
            )
        end,
        v6
    )
    local createElement = React.createElement
    local v7 = {onMultiInvite = v4, buttonText = v3.startPartyText}
    v7.participants = if not v2 or v2 == "" then nil else {v2}
    v7.partyStartedRef = u28
    local useMemo = React.useMemo
    local v8 = {a1.partyAttemptId}
    v7.analyticsInfo = useMemo(
        function() -- Line: 142; upvalues: a1 (val)
            return {selectionPageType = "QuickStartInvite", partyAttemptId = a1.partyAttemptId}
        end,
        v8
    )
    v7.onSelectedFriendsChanged = a1.onSelectedFriendsChanged
    v7.shouldHideFooterButton = a1.shouldHideFooterButton

    return createElement(SquadInviteFriends, v7)
end