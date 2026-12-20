-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.AvatarPreview
-- Decompile time: 13.79 ms

local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local Parent = AvatarSwitcher.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local sendAXCounterV2 = (require(Parent.AvatarExperienceAnalytics)).sendAXCounterV2
local OutfitViewport = require(AvatarSwitcher.Components.OutfitViewport.OutfitViewport)
local Constants = require(AvatarSwitcher.Constants)
local u39 = game:DefineFastFlag("AvatarSwitcher3DPreview", false)
local FFlagAvatarSwitcherAccurateAvatarWarning = require(Parent.AvatarExperienceFlags).FFlagAvatarSwitcherAccurateAvatarWarning
local FFlagAvatarSwitcherWarningLayoutFix = require(Parent.AvatarExperienceFlags).FFlagAvatarSwitcherWarningLayoutFix
local FFlagAvatarSwitcherCounters = require(Parent.AvatarExperienceFlags).FFlagAvatarSwitcherCounters
local FFlagAXBackgroundsInOutfitThumbnails = (require(Parent.SharedFlags)).FFlagAXBackgroundsInOutfitThumbnails
local u56 = {
    AVATAR = FoundationCloudAssets.Assets["pictograms/avatar"],
    AVATAR_ISSUE = FoundationCloudAssets.Assets["pictograms/avatar_issue"],
}

return function(a1)
    -- Line: 46
    -- upvalues: React (val), useLocalization (val), useTokens (val), Foundation (val), u56 (val), u39 (val)
    -- upvalues: OutfitViewport (val), FFlagAvatarSwitcherCounters (val), sendAXCounterV2 (val), Constants (val)
    -- upvalues: FFlagAvatarSwitcherAccurateAvatarWarning (val), FFlagAvatarSwitcherWarningLayoutFix (val)
    -- upvalues: FFlagAXBackgroundsInOutfitThumbnails (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    local useEffect = React.useEffect
    local v2 = {a1.outfitId}

    useEffect(
        function() -- Line: 48; upvalues: u5 (val)
            u5(false)
        end,
        v2
    )

    local v3 = useLocalization({
        selectAvatar = "Feature.AvatarSwitcher.Message.SelectAvatar",
        unkownSupportHeader = "Feature.AvatarSwitcher.Heading.UnknownSupport",
        unkownSupportContent = "Feature.AvatarSwitcher.Message.UnknownSupport",
        partiallyUnsupported = "Feature.AvatarSwitcher.Message.PartiallyUnsupported",
    })
    local v4 = useTokens()

    if a1.outfitId == nil then
        return (React.createElement(
            Foundation.View,
            {
                tag = "size-full col align-x-center align-y-center",
                padding = {
                    bottom = UDim.new(0, a1.messageBottomPadding or v4.Padding.Medium),
                },
            },
            {
                Image = React.createElement(
                    Foundation.Image,
                    {
                        LayoutOrder = 1,
                        Image = u56.AVATAR.assetId,
                        Size = UDim2.fromOffset(u56.AVATAR.size.X / 3, u56.AVATAR.size.Y / 3),
                    }
                ),
                Text = React.createElement(
                    Foundation.Text,
                    {tag = "auto-xy text-title-medium", LayoutOrder = 2, Text = v3.selectAvatar}
                ),
            }
        ))
    end

    if a1.showAvatarSupportWarning then
        return (React.createElement(
            Foundation.View,
            {
                tag = "size-full",
                padding = {
                    bottom = UDim.new(0, a1.messageBottomPadding or v4.Padding.Medium),
                },
            },
            {
                ScrollView = React.createElement(
                    Foundation.ScrollView,
                    {
                        tag = "size-full",
                        scroll = {
                            CanvasSize = UDim2.fromScale(0, 1),
                            AutomaticCanvasSize = Enum.AutomaticSize.Y,
                            scrollBarVisibility = Foundation.Enums.ScrollBarVisibility.None,
                        },
                    },
                    {
                        ScrollingContent = React.createElement(
                            Foundation.View,
                            {tag = "size-full col align-x-center align-y-center"},
                            {
                                Image = React.createElement(
                                    Foundation.Image,
                                    {
                                        LayoutOrder = 1,
                                        Image = u56.AVATAR_ISSUE.assetId,
                                        Size = UDim2.fromOffset(u56.AVATAR_ISSUE.size.X / 3, u56.AVATAR_ISSUE.size.Y / 3),
                                    }
                                ),
                                Header = React.createElement(
                                    Foundation.Text,
                                    {
                                        tag = "auto-y size-full-0 text-title-medium text-wrap padding-bottom-small",
                                        LayoutOrder = 2,
                                        Text = v3.unkownSupportHeader,
                                    }
                                ),
                                Content = React.createElement(
                                    Foundation.Text,
                                    {
                                        tag = "auto-y size-full-0 text-body-small text-wrap",
                                        LayoutOrder = 3,
                                        Text = v3.unkownSupportContent,
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        ))
    end

    if u39 and not v1 then
        return React.createElement(
            Foundation.View,
            {tag = "size-full col"},
            {
                OutfitViewportContainer = React.createElement(
                    Foundation.View,
                    {tag = "size-full-0 grow", LayoutOrder = 1},
                    {
                        OutfitViewport = React.createElement(
                            OutfitViewport,
                            {
                                outfitId = a1.outfitId,
                                rigType = a1.rigType,
                                onLoadingFailed = function()
                                    -- Line: 131
                                    -- upvalues: FFlagAvatarSwitcherCounters (upval), sendAXCounterV2 (upval)
                                    -- upvalues: Constants (upval), u5 (val)
                                    if FFlagAvatarSwitcherCounters then
                                        sendAXCounterV2(Constants.Counters.AvatarPreviewLoadFailed)
                                    end

                                    u5(true)
                                end,
                                onLoaded = if not FFlagAvatarSwitcherAccurateAvatarWarning then
                                    nil
                                else
                                    a1.onAvatarPreviewLoaded,
                            }
                        ),
                    }
                ),
                CompatibilityWarningContainer = not FFlagAvatarSwitcherWarningLayoutFix
                    and a1.showAvatarTypeCompatibilityWarning
                        and React.createElement(
                            Foundation.View,
                            {tag = "size-full-0 auto-y padding-y-medium", LayoutOrder = 2},
                            {
                                InfoIcon = React.createElement(
                                    Foundation.Image,
                                    {
                                        Image = "icons/actions/info",
                                        LayoutOrder = 1,
                                        Size = UDim2.fromOffset(v4.Size.Size_500, v4.Size.Size_500),
                                    }
                                ),
                                CompatibilityWarning = React.createElement(
                                    Foundation.Text,
                                    {
                                        tag = "auto-y position-top-right anchor-top-right text-caption-small text-wrap text-align-x-left padding-top-xsmall",
                                        LayoutOrder = 2,
                                        Size = UDim2.new(1, -v4.Size.Size_500 - v4.Gap.Small, 0, 0),
                                        Text = v3.partiallyUnsupported,
                                    }
                                ),
                            }
                        ),
            }
        )
    end

    local createElement_16 = React.createElement
    local Image_4 = Foundation.Image
    local v5 = {tag = "size-full"}
    local v6 = if not FFlagAXBackgroundsInOutfitThumbnails then
        ("rbxthumb://type=Outfit&id=%*&w=420&h=420"):format(a1.outfitId)
    else
        ("rbxthumb://type=Outfit&id=%*&w=420&h=420&includeBackground=true"):format(a1.outfitId)
    v5.Image = v6
    v5.ScaleType = a1.imageScaleType

    return (createElement_16(
        Image_4,
        v5,
        {}
    ))
end