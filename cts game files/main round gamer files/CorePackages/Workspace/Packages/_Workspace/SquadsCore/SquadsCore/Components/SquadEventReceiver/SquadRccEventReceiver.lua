-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadEventReceiver.SquadRccEventReceiver
-- Decompile time: 5.22 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local Constants = require(SquadsCore.Common.Constants)
local EventNames = require(SquadsCore.Analytics.EventNames)
local SquadExternalContractContext = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local SquadRccEventManager = require(SquadsCore.ServiceManager.SquadRccEventManager)
local actOnPartyNudge = require(SquadsCore.Thunks.actOnPartyNudge)
local createConversation = require(SquadsCore.Thunks.createConversation)
local encodeUserIds = require(SquadsCore.Common.encodeUserIds)

return function(a1)
    -- Line: 24
    -- upvalues: React (val), SquadExternalContractContext (val), SquadRccEventManager (val), useDispatch (val)
    -- upvalues: Constants (val), HttpService (val), EventNames (val), encodeUserIds (val), createConversation (val)
    -- upvalues: actOnPartyNudge (val), RobloxReplicatedStorage (val)
    -- types: a1: table
    local u4 = React.useContext(SquadExternalContractContext)
    local u6 = u4.useIsChatEnabled()
    local u8 = u4.useIsLoadingChatSettings()
    local useEffect = React.useEffect
    local v1 = {a1.currentSquadId, u6}

    useEffect(
        function() -- Line: 29; upvalues: SquadRccEventManager (upval), a1 (val), u6 (val)
            SquadRccEventManager:fireSquadChangeEvent(a1.currentSquadId, u6)
        end,
        v1
    )

    local u17 = useDispatch()
    local u21 = React.useRef({})
    local useCallback = React.useCallback
    local v2 = {u6, u4, u4.setSquadPrompt, u4.fireSquadAnalytics, u4.squadLocation}
    local u31 = useCallback(
        function()
            -- Line: 36
            -- upvalues: u21 (val), Constants (upval), HttpService (upval), u4 (val), EventNames (upval)
            -- upvalues: encodeUserIds (upval), u17 (val), createConversation (upval), actOnPartyNudge (upval), a1 (val)
            -- upvalues: u6 (val)
            local partySourceType

            for i, v in ipairs(u21.current) do
                partySourceType = v.partySourceType
                local data = v.data

                if partySourceType == "PartyNudge"
                    and data.nudgeType == Constants.ONE_TO_ONE_NUDGE_IN_EXPERIENCE_TYPE then
                    local u24 = HttpService:GenerateGUID(false)
                    u4.fireSquadAnalytics(
                        EventNames.SquadCreateOrJoinFromRCC,
                        {
                            partySourceType = partySourceType,
                            nudgeType = data.nudgeType,
                            nudgeId = data.nudgeId,
                            partyAttemptId = u24,
                            inviteeUserIds = encodeUserIds({data.inviteeId}),
                        }
                    )

                    u17(
                        createConversation({
                            conversationType = "one_to_one",
                            source = "createOrJoinPartyRemoteEvent",
                            userIds = {(tostring(data.inviteeId))},
                            squadContext = u4,
                            onSuccessCallback = function(a1_2)
                                -- Line: 56
                                -- upvalues: u17 (upval), actOnPartyNudge (upval), a1 (upval), Constants (upval)
                                -- upvalues: data (val), u4 (upval), u6 (upval), u24 (val)
                                local v1 = u17
                                local ACCEPT_START_PARTY_REQUEST_ACTION = if a1.currentSquadId ~= "" then
                                    Constants.REJECT_START_PARTY_REQUEST_ACTION
                                else
                                    Constants.ACCEPT_START_PARTY_REQUEST_ACTION

                                v1(actOnPartyNudge(ACCEPT_START_PARTY_REQUEST_ACTION, data.nudgeId, false, u4.setSquadPrompt, u4.fireSquadAnalytics, u4.squadLocation, u6, u24, a1_2))
                            end,
                            onErrorCallback = function()
                                -- Line: 73
                                -- upvalues: u17 (upval), actOnPartyNudge (upval), Constants (upval), data (val)
                                -- upvalues: u4 (upval), u6 (upval), u24 (val)
                                u17(actOnPartyNudge(Constants.REJECT_START_PARTY_REQUEST_ACTION, data.nudgeId, false, u4.setSquadPrompt, u4.fireSquadAnalytics, u4.squadLocation, u6, u24))
                            end,
                        })
                    )
                end
            end

            u21.current = {}
        end,
        v2
    )
    local v3 = {u8, u6, u31}

    React.useEffect(
        function() -- Line: 101; upvalues: u8 (val), u6 (val), u31 (val), u21 (val), RobloxReplicatedStorage (upval)
            if not u8 then
                if not u6 then
                    u21.current = {}
                else
                    u31()
                end
            end

            local u6_2 = nil
            coroutine.wrap(function()
                -- Line: 111
                -- upvalues: RobloxReplicatedStorage (upval), u6_2 (ref), u8 (upval), u21 (upval), u6 (upval)
                -- upvalues: u31 (upval)
                u6_2 = (RobloxReplicatedStorage:WaitForChild("CreateOrJoinParty", (1 / 0))).OnClientEvent:Connect(function(a1, a2)
                    -- Line: 115
                    -- upvalues: u8 (upval), u21 (upval), u6 (upval), u31 (upval)
                    if u8 then
                        table.insert(
                            u21.current,
                            {partySourceType = a1, data = a2}
                        )
                        return
                    end

                    if u6 then
                        u31()
                    end
                end)
            end)()

            return function() -- Line: 128; upvalues: u6_2 (ref)
                if u6_2 then
                    u6_2:Disconnect()
                end
            end
        end,
        v3
    )

    return nil
end