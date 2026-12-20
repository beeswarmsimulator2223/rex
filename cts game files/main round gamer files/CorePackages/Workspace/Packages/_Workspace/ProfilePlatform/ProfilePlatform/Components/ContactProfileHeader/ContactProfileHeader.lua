-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ContactProfileHeader.ContactProfileHeader
-- Decompile time: 7.93 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Constants = require(ProfilePlatform.Common.Constants)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local useStyleMetadata = UIBlox.Core.Style.useStyleMetadata
local LoadableImage = UIBlox.App.Loading.LoadableImage
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local HorizontalPageMargin = UIBlox.App.Container.HorizontalPageMargin

return function(a1)
    -- Line: 32
    -- upvalues: useLocalization (val), TextKeys (val), useStyle (val), useStyleMetadata (val), React (val)
    -- upvalues: ImageSetLabel (val), Images (val), LoadableImage (val), Constants (val), HorizontalPageMargin (val)
    -- upvalues: StyledTextLabel (val)
    -- types: a1: table
    local v1 = useLocalization({
        contactsProfileBody = {TextKeys.ContactsProfileBody, contactName = a1.contactName},
        failedMessage = TextKeys.NoInternet,
        fromContacts = TextKeys.FromContacts,
    })
    local v2 = useStyle()
    local v3 = useStyleMetadata()
    local Theme = v2.Theme
    local Font = v2.Font
    local createElement = React.createElement
    local v4 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 400),
        LayoutOrder = a1.layoutOrder,
    }
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        BorderSizePixel = 0,
        ZIndex = 1,
        Size = UDim2.fromScale(1, 1),
        Image = Images[v2.Theme.PlayerBackgroundDefault.Image],
    }
    v6.ImageColor3 = if not v3 or not v3.HasSurfaceOverrides then
        nil
    else
        v2.Theme.BackgroundUIDefault.Color:Lerp(v2.Theme.PlayerBackgroundDefault.Color, v2.Theme.Overlay.Transparency)
    v5.Background = createElement_2(ImageSetLabel, v6)
    v5.AvatarThumbnail = React.createElement(
        LoadableImage,
        {
            BackgroundTransparency = 1,
            useShimmerAnimationWhileLoading = true,
            ZIndex = 2,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, -48),
            Size = UDim2.new(1, -96, 1, -96),
            ScaleType = Enum.ScaleType.Fit,
            Image = a1.avatarThumbnailUrl,
        }
    )
    v5.TopGradient = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            ZIndex = 3,
            Size = UDim2.new(1, 0, 0, Constants.CONTACT_CARD_GRADIENT_HEIGHT),
            BackgroundColor3 = Theme.BackgroundDefault.Color,
        },
        {
            UIGradient = React.createElement(
                "UIGradient",
                {
                    Rotation = 90,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0),
                        (NumberSequenceKeypoint.new(1, 1)),
                    }),
                }
            ),
        }
    )
    v5.BottomGradient = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            ZIndex = 3,
            Size = UDim2.new(1, 0, 0, Constants.CONTACT_CARD_GRADIENT_HEIGHT),
            Position = UDim2.new(0, 0, 1, 0),
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = Theme.BackgroundDefault.Color,
        },
        {
            UIGradient = React.createElement(
                "UIGradient",
                {
                    Rotation = 90,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        (NumberSequenceKeypoint.new(1, 0)),
                    }),
                }
            ),
        }
    )
    v5.UserDetails = React.createElement(
        HorizontalPageMargin,
        {
            zIndex = 4,
            backgroundTransparency = 1,
            size = UDim2.new(1, 0, 0, 56),
            position = UDim2.fromScale(0, 0.9),
            anchorPoint = Vector2.new(0, 1),
        },
        {
            UserDetailsLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            Padding1 = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.fromOffset(0, 40)}
            ),
            ContactName = React.createElement(
                StyledTextLabel,
                {
                    layoutOrder = 2,
                    text = a1.contactName,
                    size = UDim2.new(1, 0, 0, 24),
                    textTruncate = Enum.TextTruncate.AtEnd,
                    textXAlignment = Enum.TextXAlignment.Left,
                    textYAlignment = Enum.TextYAlignment.Center,
                    fontStyle = Font.Header1,
                    colorStyle = Theme.TextEmphasis,
                }
            ),
            Padding2 = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 3, Size = UDim2.fromOffset(0, 15)}
            ),
            FromContacts = React.createElement(
                StyledTextLabel,
                {
                    layoutOrder = 4,
                    size = UDim2.new(1, 0, 0, 16),
                    text = v1.fromContacts,
                    textTruncate = Enum.TextTruncate.AtEnd,
                    textXAlignment = Enum.TextXAlignment.Left,
                    textYAlignment = Enum.TextYAlignment.Center,
                    fontStyle = Font.CaptionHeader,
                    colorStyle = Theme.TextMuted,
                }
            ),
        }
    )

    return createElement("Frame", v4, v5)
end