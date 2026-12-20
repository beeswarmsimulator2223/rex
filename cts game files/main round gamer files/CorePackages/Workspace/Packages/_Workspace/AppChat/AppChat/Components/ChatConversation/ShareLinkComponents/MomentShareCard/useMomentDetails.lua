-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.MomentShareCard.useMomentDetails
-- Decompile time: 7.92 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydration = require(Parent.DataHydration)
local MomentsTypes = require(Parent.MomentsTypes)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GetMomentDetailsStore = require(AppChat.Stores.GetMomentDetailsStore)
local MomentDetailsStatus = require(script.Parent.MomentDetailsStatus)
local FFlagAppChatMomentShareCardEdgeCases = require(AppChat.Flags.FFlagAppChatMomentShareCardEdgeCases)
local MomentStatus = MomentsTypes.Enums.MomentStatus
local u33 = {metadata = {}}

return function(a1, a2)
    -- Line: 35
    -- upvalues: GetMomentDetailsStore (val), React (val), SignalsReact (val), u33 (val), DataHydration (val)
    -- upvalues: MomentDetailsStatus (val), FFlagAppChatMomentShareCardEdgeCases (val), MomentStatus (val)
    -- types: a1: string
    local u4 = GetMomentDetailsStore(false)
    local v1 = {u4, a1, a2}
    local v2 = React.useMemo(
        function() -- Line: 37; upvalues: u4 (val), a1 (val), a2 (val)
            return u4.getAndFetchMomentDetails(a1, a2)
        end,
        v1
    )
    local u16 = SignalsReact.useSignalState(v2.data)
    local u20 = SignalsReact.useSignalState(v2.status)
    local v3 = u16 or u33
    local metadata = v3.metadata
    local creatorId = v3.creatorId
    local description = metadata.description
    local universeId = metadata.universeId
    local experienceName = metadata.experienceName
    local likeCount = metadata.likeCount
    local assetId = v3.assetId
    local captureType = metadata.captureType
    local assetAccessContext = metadata.assetAccessContext
    local isModerated = v3.isModerated
    local status = v3.status
    local useMemo_2 = React.useMemo
    local v4 = {}
    local v5 = u16 ~= nil
    v4[1] = u20
    v4[2] = v5
    v4[3] = creatorId
    v4[4] = description
    v4[5] = universeId
    v4[6] = experienceName
    v4[7] = likeCount
    v4[8] = assetId
    v4[9] = captureType
    v4[10] = assetAccessContext
    v4[11] = isModerated
    v4[12] = status

    return useMemo_2(
        function()
            -- Line: 57
            -- upvalues: u16 (val), u20 (val), DataHydration (upval), MomentDetailsStatus (upval)
            -- upvalues: FFlagAppChatMomentShareCardEdgeCases (upval), isModerated (val), status (val)
            -- upvalues: MomentStatus (upval), creatorId (val), description (val), universeId (val)
            -- upvalues: experienceName (val), likeCount (val), assetId (val), captureType (val)
            -- upvalues: assetAccessContext (val)
            if u16 == nil then
                if u20 == DataHydration.DataStatus.Failed then
                    return {status = MomentDetailsStatus.Error}
                end

                return {status = MomentDetailsStatus.Loading}
            end

            if not FFlagAppChatMomentShareCardEdgeCases then
                return {
                    status = MomentDetailsStatus.Ready,
                    creatorId = creatorId,
                    description = description,
                    universeId = universeId,
                    experienceName = experienceName,
                    likeCount = likeCount,
                    assetId = assetId,
                    captureType = captureType,
                    assetAccessContext = assetAccessContext,
                }
            end

            if isModerated ~= true and status ~= MomentStatus.Deleted then
                return {
                    status = MomentDetailsStatus.Ready,
                    creatorId = creatorId,
                    description = description,
                    universeId = universeId,
                    experienceName = experienceName,
                    likeCount = likeCount,
                    assetId = assetId,
                    captureType = captureType,
                    assetAccessContext = assetAccessContext,
                }
            end

            return {status = MomentDetailsStatus.Unavailable}
        end,
        v4
    )
end