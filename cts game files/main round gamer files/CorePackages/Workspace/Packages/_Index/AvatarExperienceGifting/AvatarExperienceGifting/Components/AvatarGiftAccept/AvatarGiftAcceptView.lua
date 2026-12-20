-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceGifting.AvatarExperienceGifting.Components.AvatarGiftAccept.AvatarGiftAcceptView
-- Decompile time: 1.45 ms

local Parent = script:FindFirstAncestor("AvatarExperienceGifting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Gifting = require(Parent.Gifting)
local AvatarGiftInfoPanelView = require(script.Parent.Parent.AvatarGiftInfoPanel.AvatarGiftInfoPanelView)
local GiftAcceptView = Gifting.Components.GiftAcceptView
local useTokens = Foundation.Hooks.useTokens

return React.memo(function(a1)
    -- Line: 22
    -- upvalues: useTokens (val), React (val), AvatarGiftInfoPanelView (val), GiftAcceptView (val)
    local v1 = useTokens()
    local thumbnailUrl = a1.thumbnailUrl
    local itemName = a1.itemName
    local captionText = a1.captionText
    local Size_2000 = v1.Size.Size_2000

    return React.createElement(
        GiftAcceptView,
        {
            isOpen = a1.isOpen,
            titleText = a1.titleText,
            userInfoProps = a1.userInfoProps,
            giftPresentation = React.useMemo(
                function()
                    -- Line: 30
                    -- upvalues: React (upval), AvatarGiftInfoPanelView (upval), thumbnailUrl (val), itemName (val)
                    -- upvalues: captionText (val), Size_2000 (val)
                    return React.createElement(
                        AvatarGiftInfoPanelView,
                        {
                            thumbnailUrl = thumbnailUrl,
                            itemName = itemName,
                            captionText = captionText,
                            thumbnailSize = Size_2000,
                        }
                    )
                end,
                {thumbnailUrl, itemName, captionText, Size_2000}
            ),
            state = a1.state,
            acceptLabel = a1.acceptLabel,
            isAcceptLoading = a1.isAcceptLoading,
            isAcceptDisabled = a1.isAcceptDisabled,
            onAccept = a1.onAccept,
            rejectLabel = a1.rejectLabel,
            isRejectLoading = a1.isRejectLoading,
            isRejectDisabled = a1.isRejectDisabled,
            onReject = a1.onReject,
            disclaimerText = a1.disclaimerText,
            onClose = a1.onClose,
        }
    )
end)