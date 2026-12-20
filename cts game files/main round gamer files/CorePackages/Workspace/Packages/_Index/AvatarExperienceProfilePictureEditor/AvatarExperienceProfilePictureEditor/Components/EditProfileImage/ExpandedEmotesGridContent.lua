-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.EditProfileImage.ExpandedEmotesGridContent
-- Decompile time: 4.92 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local View = Foundation.View
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize
local useLocalization = Localization.Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens
local ScrollSection = require(AvatarExperienceProfilePictureEditor.Components.ScrollSection)
local SectionHeader = require(AvatarExperienceProfilePictureEditor.Components.SectionTitle.SectionHeader)
local AssetPickerGrid = require(AvatarExperienceProfilePictureEditor.Components.AssetPicker.AssetPickerGrid)
local VirtualizedFeedContainer = require(AvatarExperienceProfilePictureEditor.Components.AssetPicker.VirtualizedFeedContainer)
local getAssetPickerStatus = require(AvatarExperienceProfilePictureEditor.Utils.getAssetPickerStatus)
local TextKeys = require(AvatarExperienceProfilePictureEditor.Common.TextKeys)
local useEditProfileImageActions = (require(AvatarExperienceProfilePictureEditor.Context.EditProfileImageActionsContext)).useEditProfileImageActions

return function(a1)
    -- Line: 50
    -- upvalues: useTokens (val), useEditProfileImageActions (val), useLocalization (val), TextKeys (val), React (val)
    -- upvalues: getAssetPickerStatus (val), View (val), SectionHeader (val), ScrollSection (val), AssetPickerGrid (val)
    -- upvalues: Button (val), ButtonVariant (val), InputSize (val), FillBehavior (val), VirtualizedFeedContainer (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useEditProfileImageActions()
    local u15 = useLocalization({
        emotes = TextKeys.Emotes,
        details = TextKeys.DetailsButton,
        recommendations = TextKeys.Recommendations,
        shopForMore = TextKeys.ShopForMore,
    })
    local useMemo = React.useMemo
    local v3 = {u15.details}
    local v4 = useMemo(
        function() -- Line: 59; upvalues: u15 (val)
            return {details = u15.details}
        end,
        v3
    )
    local v5 = getAssetPickerStatus(a1.emotesLoading, a1.emotesError)
    local useInternalScroll = true

    if v5 == "ready" then
        useInternalScroll = a1.useInternalScroll
    end

    local v6 = React.createElement(
        View,
        {
            tag = {
                ["auto-xy padding-x-xlarge"] = useInternalScroll,
                ["auto-xy padding-x-xlarge padding-bottom-medium"] = not useInternalScroll,
            },
        },
        {
            Title = React.createElement(
                SectionHeader,
                {title = u15.emotes, onBack = a1.onTitleBack}
            ),
        }
    )

    if v5 ~= "ready" then
        return React.createElement(
            ScrollSection,
            {
                pinHeader = true,
                useInternalScroll = true,
                layoutOrder = a1.layoutOrder,
                header = v6,
            },
            {
                OwnedEmotes = React.createElement(
                    AssetPickerGrid,
                    {
                        layoutOrder = 1,
                        status = v5,
                        items = a1.ownedEmoteItems,
                        onRetry = a1.onRetryEmotes,
                        selectedId = a1.selectedEmoteId,
                        onSelect = a1.onSelectEmote,
                        onDetailsActivated = v2.onOpenEmoteDetails,
                        tileSize = a1.tileSize,
                        containerWidth = a1.containerWidth,
                    }
                ),
            }
        )
    end

    local v7 = nil

    if not a1.hasMoreEmotes and not a1.isLoadingMoreEmotes and not a1.hasLoadMoreEmotesError then
        v7 = React.createElement(
            View,
            {tag = "col size-full-0 auto-y padding-top-xlarge"},
            {
                Recommendations = React.createElement(
                    AssetPickerGrid,
                    {
                        layoutOrder = 2,
                        title = u15.recommendations,
                        items = a1.recommendedEmoteItems,
                        selectedId = a1.selectedEmoteId,
                        onSelect = a1.onSelectEmote,
                        onDetailsActivated = v2.onOpenEmoteDetails,
                        footerComponent = React.createElement(
                            Button,
                            {
                                text = u15.shopForMore,
                                variant = ButtonVariant.Standard,
                                size = InputSize.Medium,
                                fillBehavior = FillBehavior.Fill,
                                onActivated = v2.onShopForMoreEmotes,
                            }
                        ),
                        tileSize = a1.tileSize,
                        containerWidth = a1.containerWidth,
                    }
                ),
            }
        )
    end

    return React.createElement(
        View,
        {
            tag = {
                ["col grow gap-medium size-full-0 padding-top-xlarge"] = useInternalScroll,
                ["col grow size-full-0 padding-top-xlarge"] = not useInternalScroll,
            },
            LayoutOrder = a1.layoutOrder,
        },
        {
            Header = if not useInternalScroll then nil else v6,
            FeedContainer = React.createElement(
                View,
                {tag = "grow size-full-0", LayoutOrder = if not useInternalScroll then 1 else 2},
                {
                    Feed = React.createElement(
                        VirtualizedFeedContainer,
                        {
                            items = a1.ownedEmoteItems,
                            selectedId = a1.selectedEmoteId,
                            onSelect = a1.onSelectEmote,
                            onDetailsActivated = v2.onOpenEmoteDetails,
                            labels = v4,
                            minTileSize = a1.tileSize,
                            initialContainerWidth = a1.containerWidth,
                            gap = v1.Gap.Medium,
                            horizontalPadding = v1.Padding.XLarge,
                            strokeInset = v1.Padding.XSmall,
                            onMoreItems = a1.onMoreEmotes,
                            hasMoreItems = a1.hasMoreEmotes,
                            isLoadingMore = a1.isLoadingMoreEmotes,
                            hasLoadMoreError = a1.hasLoadMoreEmotesError,
                            onRetryLoadMore = a1.onMoreEmotes,
                            listHeaderComponent = if not useInternalScroll then v6 else nil,
                            listFooterComponent = v7,
                        }
                    ),
                }
            ),
        }
    )
end