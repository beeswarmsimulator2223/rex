-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadEventReceiver.SquadParentChannelEventReceiver
-- Decompile time: 4.86 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local Constants = require(SquadsCore.Common.Constants)
local Logger = require(SquadsCore.Logger)
local RoduxSquads = require(SquadsCore.RoduxSquads)
local SquadExternalContractContext = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local fetchActiveSquad = require(SquadsCore.Thunks.fetchActiveSquad)
local serializeTable = require(SquadsCore.Utils.serializeTable)
local React = require(Parent.React)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch

return function(a1)
    -- Line: 22
    -- upvalues: useDispatch (val), React (val), SquadExternalContractContext (val), RealtimeDelivery (val)
    -- upvalues: Constants (val), Logger (val), serializeTable (val), RoduxSquads (val), fetchActiveSquad (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u6 = React.useContext(SquadExternalContractContext)
    local useRealtimeNamespace = RealtimeDelivery.useRealtimeNamespace
    local COMMUNICATION_CHANNEL_RTN_NAMESPACE = Constants.COMMUNICATION_CHANNEL_RTN_NAMESPACE
    local v1 = {u2, a1.currentParentChannelId, u6.fetchParentChannelDetails}

    useRealtimeNamespace(
        COMMUNICATION_CHANNEL_RTN_NAMESPACE,
        function(a1_2)
            -- Line: 27
            -- upvalues: Constants (upval), a1 (val), Logger (upval), serializeTable (upval), u2 (val)
            -- upvalues: RoduxSquads (upval), fetchActiveSquad (upval)
            if table.find(Constants.PARENT_CHANNEL_TYPES, a1_2.ChannelType) then
                local currentParentChannelId = a1.currentParentChannelId
                    and a1.currentParentChannelId == a1_2.ChannelId

                if currentParentChannelId then
                    Logger:debug("Parent squad channel RTN received. Detail: {}, CurrentParentChannelId: {}", serializeTable(a1_2), a1.currentParentChannelId)

                    if a1_2.Type ~= Constants.CHANNEL_DELETED_DETAIL_TYPE
                        and a1_2.Type ~= Constants.CHANNEL_ARCHIVED_DETAIL_TYPE
                        and a1_2.Type ~= Constants.CHANNEL_LOCAL_USER_REMOVED_DETAIL_TYPE then
                        if a1_2.Type == Constants.CHANNEL_PARTICIPANT_REMOVED_DETAIL_TYPE then
                            u2(fetchActiveSquad())
                        end

                        return
                    end

                    u2(RoduxSquads.Actions.CurrentSquadUpdated(nil))
                end
            end
        end,
        v1
    )

    local useEffect = React.useEffect
    local v2 = {u2, a1.currentParentChannelId, u6.fetchParentChannelDetails}

    useEffect(
        function() -- Line: 54; upvalues: a1 (val), u6 (val), u2 (val)
            if a1.currentParentChannelId and a1.currentParentChannelId ~= "" then
                u6.fetchParentChannelDetails(u2, a1.currentParentChannelId)
            end
        end,
        v2
    )

    return nil
end