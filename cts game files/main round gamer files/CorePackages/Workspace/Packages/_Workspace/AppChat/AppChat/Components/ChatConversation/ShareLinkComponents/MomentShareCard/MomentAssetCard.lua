-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.MomentShareCard.MomentAssetCard
-- Decompile time: 2.35 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(Parent.MomentsTypes)

local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AssetCardView = require(AppChat.Components.ChatConversation.AssetCardView.AssetCardView)

require(AppChat.Components.ChatConversation.Grouping.MessageGroupShape)

local toMomentAssetCardProps = require(script.Parent.toMomentAssetCardProps)
local useMomentShareCardViewModel = require(script.Parent.useMomentShareCardViewModel)
local FFlagAppChatMomentShareCardHideMomentsGlyph = require(AppChat.Flags.FFlagAppChatMomentShareCardHideMomentsGlyph)

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: useMomentShareCardViewModel (val), useLocalization (val), React (val), AssetCardView (val)
    -- upvalues: toMomentAssetCardProps (val), FFlagAppChatMomentShareCardHideMomentsGlyph (val)
    -- types: a1: table
    local v1 = useMomentShareCardViewModel({
        momentId = a1.momentId,
        targetIdType = a1.targetIdType,
        openMomentsDeepLink = a1.openMomentsDeepLink,
    })
    local v2 = useLocalization({
        errorText = "Feature.Chat.Label.ContentLoadingFailed",
        unavailableText = "Feature.Moments.Label.MomentUnavailableDefault",
    })

    return React.createElement(
        AssetCardView,
        toMomentAssetCardProps(
            v1,
            {
                groupShape = a1.groupShape,
                mediaRef = a1.mediaRef,
                errorText = v2.errorText,
                unavailableText = v2.unavailableText,
                showMomentsGlyph = not FFlagAppChatMomentShareCardHideMomentsGlyph,
            }
        )
    )
end)