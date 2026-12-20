-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadEventReceiver.SquadAppChatEventReceiver
-- Decompile time: 3.62 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local Constants = require(SquadsCore.Common.Constants)
local SquadExternalContractContext = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local useCurrentSquadParentChannelId = require(SquadsCore.Hooks.useCurrentSquadParentChannelId)
local React = require(Parent.React)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local SharedFlags = require(Parent.SharedFlags)
local useDispatch = (require(Parent.RoactUtils)).Hooks.RoactRodux.useDispatch
local FFlagSquadAppChatRTNFix = SharedFlags.FFlagSquadAppChatRTNFix

return function(a1)
    -- Line: 20
    -- upvalues: useDispatch (val), React (val), SquadExternalContractContext (val), FFlagSquadAppChatRTNFix (val)
    -- upvalues: useCurrentSquadParentChannelId (val), RealtimeDelivery (val), Constants (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u6 = React.useContext(SquadExternalContractContext)
    local conversationId = if not FFlagSquadAppChatRTNFix then
        a1.conversationId
    else
        useCurrentSquadParentChannelId()
    local useRealtimeNamespace = RealtimeDelivery.useRealtimeNamespace
    local COMMUNICATION_CHANNEL_RTN_NAMESPACE = Constants.COMMUNICATION_CHANNEL_RTN_NAMESPACE
    local v1 = {u2, conversationId, u6.fetchParentChannelDetails}

    useRealtimeNamespace(
        COMMUNICATION_CHANNEL_RTN_NAMESPACE,
        function(a1_2)
            -- Line: 28
            -- upvalues: FFlagSquadAppChatRTNFix (upval), a1 (val), Constants (upval), conversationId (val), u6 (val)
            -- upvalues: u2 (val)
            local conversationId_2 = if not FFlagSquadAppChatRTNFix then
                a1.conversationId and a1.conversationId == a1_2.ChannelId
            else
                false

            if a1_2.ChannelType == Constants.SQUAD_CHANNEL_TYPE then
                if FFlagSquadAppChatRTNFix then
                    conversationId_2 = conversationId and conversationId == a1_2.ParentChannelId
                end

                if a1_2.Type ~= Constants.CHANNEL_CREATED_DETAIL_TYPE then
                    if a1_2.Type == Constants.CHANNEL_DELETED_DETAIL_TYPE then
                        u6.fetchParentChannelDetails(u2, a1_2.ParentChannelId)
                    end
                elseif not conversationId_2 or a1_2.Type == Constants.CHANNEL_DELETED_DETAIL_TYPE then
                    u6.fetchParentChannelDetails(u2, a1_2.ParentChannelId)
                end

                if a1_2.Type == Constants.CHANNEL_UPDATED_DETAIL_TYPE
                    and a1_2.PreviousChannelStatus
                    and a1_2.PreviousChannelStatus.ParentChannelId then
                    u6.fetchParentChannelDetails(u2, a1_2.PreviousChannelStatus.ParentChannelId)
                end
            end
        end,
        v1
    )

    return nil
end