-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.getShareLinkV2Presentation
-- Decompile time: 2.00 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydration = require(Parent.DataHydration)
local ShareLinkClassification = require(AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.ShareLinkClassification)
local ShareLinkV2Presentation = require(script.Parent.ShareLinkV2Presentation)
local isAssetCardClassification = require(script.Parent.isAssetCardClassification)
local FFlagAppChatMomentShareCard = require(AppChat.Flags.FFlagAppChatMomentShareCard)
local DataStatus = DataHydration.DataStatus

return function(a1, a2)
    -- Line: 19
    -- upvalues: DataStatus (val), ShareLinkV2Presentation (val), FFlagAppChatMomentShareCard (val)
    -- upvalues: ShareLinkClassification (val), isAssetCardClassification (val)
    if a1 == nil then
        if a2 == DataStatus.NotReady then
            return ShareLinkV2Presentation.Loading
        end

        return ShareLinkV2Presentation.Fallback
    end

    if FFlagAppChatMomentShareCard and a1.type == ShareLinkClassification.Moment then
        return ShareLinkV2Presentation.Card
    end

    if isAssetCardClassification(a1) then
        return ShareLinkV2Presentation.Card
    end

    return ShareLinkV2Presentation.Fallback
end