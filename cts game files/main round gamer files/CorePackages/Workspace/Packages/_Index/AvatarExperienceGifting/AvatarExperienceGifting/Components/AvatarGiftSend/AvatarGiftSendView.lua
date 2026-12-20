-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceGifting.AvatarExperienceGifting.Components.AvatarGiftSend.AvatarGiftSendView
-- Decompile time: 1.20 ms

local Parent = script:FindFirstAncestor("AvatarExperienceGifting").Parent
local React = require(Parent.React)
local Gifting = require(Parent.Gifting)
local AvatarGiftInfoPanelView = require(script.Parent.Parent.AvatarGiftInfoPanel.AvatarGiftInfoPanelView)
local GiftSendView = Gifting.Components.GiftSendView

return React.memo(function(a1) -- Line: 22; upvalues: React (val), AvatarGiftInfoPanelView (val), GiftSendView (val)
    local thumbnailUrl = a1.thumbnailUrl
    local itemName = a1.itemName
    local priceText = a1.priceText
    local originalPriceText = a1.originalPriceText
    local pricingNote = a1.pricingNote

    return React.createElement(
        GiftSendView,
        {
            isOpen = a1.isOpen,
            titleText = a1.titleText,
            onBack = a1.onBack,
            allowance = a1.allowance,
            userInfoProps = a1.userInfoProps,
            giftPresentation = React.useMemo(
                function()
                    -- Line: 29
                    -- upvalues: React (upval), AvatarGiftInfoPanelView (upval), thumbnailUrl (val), itemName (val)
                    -- upvalues: priceText (val), originalPriceText (val), pricingNote (val)
                    return React.createElement(
                        AvatarGiftInfoPanelView,
                        {
                            thumbnailUrl = thumbnailUrl,
                            itemName = itemName,
                            priceText = priceText,
                            originalPriceText = originalPriceText,
                            pricingNote = pricingNote,
                        }
                    )
                end,
                {thumbnailUrl, itemName, priceText, originalPriceText, pricingNote}
            ),
            savingsPresentation = a1.savingsPresentation,
            state = a1.state,
            buyLabel = a1.buyLabel,
            isBuyLoading = a1.isBuyLoading,
            isBuyDisabled = a1.isBuyDisabled,
            onBuy = a1.onBuy,
            disclaimerText = a1.disclaimerText,
            onClose = a1.onClose,
        }
    )
end)