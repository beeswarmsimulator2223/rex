-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.EditProfileImage.CombinedCarouselsContent
-- Decompile time: 2.87 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local useLocalization = Localization.Hooks.useLocalization
local ScrollSection = require(AvatarExperienceProfilePictureEditor.Components.ScrollSection)
local AssetPickerCarousel = require(AvatarExperienceProfilePictureEditor.Components.AssetPicker.AssetPickerCarousel)

require(AvatarExperienceProfilePictureEditor.Components.AssetPicker.AssetPickerTile)

local ShopMoreCarouselTile = require(AvatarExperienceProfilePictureEditor.Components.AssetPicker.ShopMoreCarouselTile)
local getAssetPickerStatus = require(AvatarExperienceProfilePictureEditor.Utils.getAssetPickerStatus)
local TextKeys = require(AvatarExperienceProfilePictureEditor.Common.TextKeys)
local useEditProfileImageActions = require(AvatarExperienceProfilePictureEditor.Context.EditProfileImageActionsContext).useEditProfileImageActions

return function(a1)
    -- Line: 52
    -- upvalues: useEditProfileImageActions (val), useLocalization (val), TextKeys (val), getAssetPickerStatus (val)
    -- upvalues: React (val), ShopMoreCarouselTile (val), ScrollSection (val), View (val), AssetPickerCarousel (val)
    -- upvalues: IconName (val)
    -- types: a1: table
    local v1 = useEditProfileImageActions()
    local v2 = useLocalization({
        emotes = TextKeys.Emotes,
        frames = TextKeys.Frames,
        shopForMore = TextKeys.ShopForMore,
    })
    local v3 = getAssetPickerStatus(a1.emotesLoading, a1.emotesError)

    return React.createElement(
        ScrollSection,
        {
            pinHeader = false,
            layoutOrder = a1.layoutOrder,
            useInternalScroll = a1.useInternalScroll,
        },
        {
            Sections = React.createElement(
                View,
                {tag = "col gap-xsmall size-full-0 auto-y"},
                {
                    Emotes = React.createElement(
                        AssetPickerCarousel,
                        {
                            layoutOrder = 1,
                            title = v2.emotes,
                            status = v3,
                            onRetry = a1.onRetryEmotes,
                            items = a1.emoteItems,
                            selectedId = a1.selectedEmoteId,
                            onSelect = a1.onSelectEmote,
                            onDetailsActivated = v1.onOpenEmoteDetails,
                            onTitleActivated = a1.onExpandEmotes,
                            trailingCarouselComponent = if v3 ~= "ready" then
                                nil
                            else
                                React.createElement(
                                    ShopMoreCarouselTile,
                                    {
                                        label = v2.shopForMore,
                                        tileSize = a1.tileSize,
                                        layoutOrder = #a1.emoteItems + 1,
                                        onActivated = v1.onShopForMoreEmotes,
                                    }
                                ),
                            tileSize = a1.tileSize,
                        }
                    ),
                    Frames = if not a1.showFrames then
                        nil
                    else
                        React.createElement(
                            AssetPickerCarousel,
                            {
                                layoutOrder = 2,
                                title = v2.frames,
                                titleLeadingIconName = IconName.RobloxPlus,
                                status = getAssetPickerStatus(a1.framesLoading, a1.framesError),
                                onRetry = a1.onRetryFrames,
                                bannerComponent = a1.framesBannerComponent,
                                items = a1.frameItems,
                                selectedId = a1.selectedFrameId,
                                onSelect = a1.onSelectFrame,
                                onTitleActivated = a1.onExpandFrames,
                                tileSize = a1.tileSize,
                            }
                        ),
                }
            ),
        }
    )
end