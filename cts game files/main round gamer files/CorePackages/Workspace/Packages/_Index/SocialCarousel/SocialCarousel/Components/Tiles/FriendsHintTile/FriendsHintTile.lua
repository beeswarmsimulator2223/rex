-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.Tiles.FriendsHintTile.FriendsHintTile
-- Decompile time: 4.78 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Constants = require(SocialCarousel.Common.Constants)
local useXSmallTileTypography = require(SocialCarousel.Hooks.useXSmallTileTypography)
local FFlagSocialCarouselXSmallTileText = require(SocialCarousel.Flags.FFlagSocialCarouselXSmallTileText)
local FFlagSocialCarouselFixFriendsHintClipping = require(SocialCarousel.Flags.FFlagSocialCarouselFixFriendsHintClipping)
local useTokens = Foundation.Hooks.useTokens
local useSocialCarouselContext = require(SocialCarousel.Contexts.useSocialCarouselContext)
local Text = Foundation.Text
local View = Foundation.View
local FFlagSocialCarouselShareQREnabled = (require(Parent.SharedFlags)).FFlagSocialCarouselShareQREnabled

return function(a1)
    -- Line: 26
    -- upvalues: useSocialCarouselContext (val), FFlagSocialCarouselXSmallTileText (val), useTokens (val)
    -- upvalues: useXSmallTileTypography (val), FFlagSocialCarouselShareQREnabled (val), Constants (val)
    -- upvalues: useLocalization (val), React (val), View (val), FFlagSocialCarouselFixFriendsHintClipping (val)
    -- upvalues: Text (val)
    -- types: a1: table
    local u2 = useSocialCarouselContext()
    local v1 = if not FFlagSocialCarouselXSmallTileText then nil else useTokens()
    local v2 = if not FFlagSocialCarouselXSmallTileText then nil else useXSmallTileTypography()
    local v3 = nil
    local v4 = nil

    if FFlagSocialCarouselXSmallTileText and v2 and v1 then
        v3 = {
            Font = v1.Typography.BodySmall.Font,
            FontSize = v1.FontSize.FontSize_200,
            LineHeight = v1.Typography.BodySmall.LineHeight,
        }
        v4 = {
            Font = v1.Typography.TitleMedium.Font,
            FontSize = v1.FontSize.FontSize_200,
            LineHeight = v1.Typography.TitleMedium.LineHeight,
        }
    end

    local v5 = useLocalization(
        if not FFlagSocialCarouselShareQREnabled then
            {
                friendsHintTitle = Constants.LOCALIZATION.FRIENDS_HINT_TITLE,
                friendsHintBody = Constants.LOCALIZATION.FRIENDS_HINT_BODY,
            }
        else
            {
                friendsHintBold = Constants.LOCALIZATION.FRIENDS_HINT_BOLD,
                friendsHintPlain = Constants.LOCALIZATION.FRIENDS_HINT_PLAIN,
            }
    )
    React.useEffect(
        function() -- Line: 57; upvalues: u2 (val), Constants (upval)
            u2.onSuccessfulRender(Constants.ANALYTICS.UI_LOADING_EVENTS.EMPTY_HINT)
        end,
        {}
    )

    local createElement = React.createElement
    local v6 = {
        BackgroundTransparency = 1,
        tag = "col auto-none align-y-center",
        Size = UDim2.new(a1.itemSize.X.Scale, if not FFlagSocialCarouselShareQREnabled then a1.itemSize.X.Offset + Constants.TILE_TEXT_WIDTH else if not FFlagSocialCarouselFixFriendsHintClipping then a1.itemSize.X.Offset + Constants.TILE_TEXT_WIDTH else a1.itemSize.X.Offset, a1.itemSize.Y.Scale, if not FFlagSocialCarouselXSmallTileText then a1.itemSize.Y.Offset - Constants.TILE_TEXT_HEIGHT else if not v2 then a1.itemSize.Y.Offset - Constants.TILE_TEXT_HEIGHT else a1.itemSize.X.Offset),
        LayoutOrder = a1.index,
    }
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {BackgroundTransparency = 1}
    local v9 = {
        ["size-full-0 auto-y"] = FFlagSocialCarouselShareQREnabled and FFlagSocialCarouselFixFriendsHintClipping,
        ["auto-xy"] = FFlagSocialCarouselShareQREnabled and not FFlagSocialCarouselFixFriendsHintClipping,
        ["col gap-xxsmall auto-xy"] = not FFlagSocialCarouselShareQREnabled,
    }
    v8.tag = v9

    if not FFlagSocialCarouselShareQREnabled then
        v9 = {
            Title = React.createElement(
                Text,
                {
                    tag = "text-title-medium text-align-x-left auto-xy text-wrap",
                    LayoutOrder = 1,
                    Text = v5.friendsHintTitle,
                    fontStyle = v4,
                }
            ),
        }
        v9.Subtitle = React.createElement(
            Text,
            {
                tag = "text-body-small text-align-x-left auto-xy text-wrap",
                LayoutOrder = 2,
                Text = v5.friendsHintBody,
                fontStyle = v3,
            }
        )
    else
        v9 = {
            HintText = React.createElement(
                Text,
                {
                    RichText = true,
                    Text = ("<b>%*</b> %*"):format(v5.friendsHintBold, v5.friendsHintPlain),
                    fontStyle = v3,
                    tag = if not FFlagSocialCarouselFixFriendsHintClipping then
                        "text-body-small text-align-x-left auto-xy text-wrap"
                    else
                        "size-full-0 auto-y text-body-small text-wrap text-align-x-left",
                }
            ),
        }
    end

    v7.Content = createElement_2(View, v8, v9)

    return createElement(View, v6, v7)
end