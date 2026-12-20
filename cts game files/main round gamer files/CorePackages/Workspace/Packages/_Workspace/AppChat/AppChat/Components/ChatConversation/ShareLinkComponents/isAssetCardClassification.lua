-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.isAssetCardClassification
-- Decompile time: 1.60 ms

local AppChat = script:FindFirstAncestor("AppChat")
local ShareLinkClassification = require(AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.ShareLinkClassification)
local FFlagAppChatPlusReferralAssetCard = require(AppChat.Flags.FFlagAppChatPlusReferralAssetCard)
local FFlagAppChatMomentAssetCard = require(AppChat.Flags.FFlagAppChatMomentAssetCard)
local FFlagAppChatGenericShareLinkCard = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)

return function(a1)
    -- Line: 13
    -- upvalues: FFlagAppChatPlusReferralAssetCard (val), ShareLinkClassification (val)
    -- upvalues: FFlagAppChatMomentAssetCard (val), FFlagAppChatGenericShareLinkCard (val)
    if a1 == nil then
        return false
    end

    if FFlagAppChatPlusReferralAssetCard and a1.type == ShareLinkClassification.PlusReferral then
        return true
    end

    if FFlagAppChatMomentAssetCard and a1.type == ShareLinkClassification.Moment then
        return true
    end

    local v1 = FFlagAppChatGenericShareLinkCard

    if v1 then
        v1 = true

        if a1.type ~= ShareLinkClassification.Unhandled then
            v1 = a1.type == ShareLinkClassification.Invalid
        end
    end

    return v1
end