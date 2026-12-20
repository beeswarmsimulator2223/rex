-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu.Components.FriendInfo
-- Decompile time: 11.27 ms

local FriendsMenu = script:FindFirstAncestor("FriendsMenu")
local Parent = FriendsMenu.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local UserModel = require(Parent.UserLib).Models.UserModel
local LocalizationHelper = (require(Parent.NotificationsCommon)).LocalizationHelper

require(Parent.NotificationsCommon)
require(FriendsMenu.friendsMenuModalType)

local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local OpenTypeSupport = UIBlox.Utility.OpenTypeSupport
local useStyle = UIBlox.Core.Style.useStyle
local getLocalizedStrings = LocalizationHelper.getLocalizedStrings
local GetFFlagLuaAppEnableOpenTypeSupport = require(Parent.SharedFlags).GetFFlagLuaAppEnableOpenTypeSupport
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local useIsRobloxSubscriber = (require(Parent.UserProfiles)).Hooks.useIsRobloxSubscriber
local u60 = {online = "Common.Presence.Label.Online", inStudio = "Common.Presence.Label.RobloxStudio"}
local u61 = Images["icons/logo/studiologo_small"]

local function v1(a1, a2) -- Line: 37; upvalues: UserModel (val)
    if a1.presence == UserModel.PresenceType.IN_GAME then
        return a1.lastLocation
    end

    if a1.presence == UserModel.PresenceType.ONLINE then
        return a2.online
    end

    if a1.presence == UserModel.PresenceType.IN_STUDIO then
        return a2.inStudio
    end

    return "@" .. a1.name
end

return function(a1)
    -- Line: 58
    -- upvalues: useStyle (val), getLocalizedStrings (val), u60 (val), UserModel (val), useIsRobloxSubscriber (val)
    -- upvalues: FFlagEnableBlackbirdCheck (val), React (val), Skeleton (val), Radius (val), normalizeFontFace (val)
    -- upvalues: Foundation (val), ImageSetLabel (val), u61 (val), GetFFlagLuaAppEnableOpenTypeSupport (val)
    -- upvalues: OpenTypeSupport (val)
    -- types: a1: table
    local createElement_13, createElement_16, lastLocation, v1, v2, v3
    local v4 = useStyle()
    local Theme = v4.Theme
    local Font = v4.Font
    local v5 = Font.BaseSize * Font.Header2.RelativeSize
    local v6 = Font.BaseSize * Font.CaptionBody.RelativeSize
    local v7 = getLocalizedStrings(u60)
    local friend = a1.friend

    assert(friend, "friend should be non-nil. Silence type checker.")

    local v8 = friend.presence == UserModel.PresenceType.IN_STUDIO
    local v9 = useIsRobloxSubscriber(if not FFlagEnableBlackbirdCheck then nil else if not friend.id then nil else friend.id)
    local v10 = if a1.isFetchingFriendsNames then
        React.createElement(
            Skeleton,
            {LayoutOrder = 1, Size = UDim2.new(0, 120, 0, 10), radius = Radius.Small}
        )
    else
        if not FFlagEnableBlackbirdCheck or not v9 then
            React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, v5),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Text = friend.displayName,
                    TextSize = v5,
                    TextColor3 = Theme.TextEmphasis.Color,
                    TextTransparency = Theme.TextEmphasis.Transparency,
                    FontFace = normalizeFontFace(v4.Tokens.Typography.TitleLarge.Font),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            )
        else
            React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, v5),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                {
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, 4),
                        }
                    ),
                    DisplayName = React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            TextWrapped = false,
                            LayoutOrder = 1,
                            Size = UDim2.new(0, 0, 0, v5),
                            AutomaticSize = Enum.AutomaticSize.XY,
                            Text = friend.displayName,
                            TextSize = v5,
                            TextColor3 = Theme.TextEmphasis.Color,
                            TextTransparency = Theme.TextEmphasis.Transparency,
                            FontFace = normalizeFontFace(v4.Tokens.Typography.TitleLarge.Font),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                        },
                        {
                            UIFlexItem = React.createElement(
                                "UIFlexItem",
                                {FlexMode = Enum.UIFlexMode.Shrink}
                            ),
                        }
                    ),
                    SubscriptionBadge = React.createElement(
                        Foundation.Icon,
                        {
                            LayoutOrder = 2,
                            name = Foundation.Enums.IconName.RobloxPlus,
                            size = Foundation.Enums.IconSize.Small,
                            style = {
                                Color3 = Theme.TextEmphasis.Color,
                                Transparency = Theme.TextEmphasis.Transparency,
                            },
                        }
                    ),
                }
            )
    local createElement_8 = React.createElement
    local v11 = {
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Position = a1.position,
        Size = a1.size,
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v12 = {
        UIFlexItem = React.createElement(
            "UIFlexItem",
            {FlexMode = Enum.UIFlexMode.Shrink}
        ),
    }
    v12.Padding = React.createElement(
        "UIPadding",
        {PaddingLeft = UDim.new(0, 12)}
    )
    local createElement_11 = React.createElement
    local v13 = {
        FillDirection = Enum.FillDirection.Vertical,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 4),
    }
    v12.ListLayout = createElement_11("UIListLayout", v13)
    v12.DisplayName = v10

    if not a1.isFetchingFriendsNames then
        createElement_13 = React.createElement
        v13 = {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, 0, 0, v6),
        }
        v2 = {
            ListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 4),
                }
            ),
            StudioImage = v8
                and React.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        Image = u61,
                        ImageColor3 = Theme.TextDefault.Color,
                        ImageTransparency = Theme.TextDefault.Transparency,
                        Size = UDim2.new(0, v6, 0, v6),
                    }
                ),
        }
        createElement_16 = React.createElement
        v3 = {
            BackgroundTransparency = 1,
            TextWrapped = true,
            LayoutOrder = 2,
            Size = UDim2.new(1, -v6, 0, v6),
            AutomaticSize = Enum.AutomaticSize.Y,
        }
        lastLocation = if friend.presence ~= UserModel.PresenceType.IN_GAME then
            if friend.presence ~= UserModel.PresenceType.ONLINE then
                if friend.presence ~= UserModel.PresenceType.IN_STUDIO then
                    "@" .. friend.name
                else
                    v7.inStudio
            else
                v7.online
        else
            friend.lastLocation
        v3.Text = lastLocation
        v3.TextSize = v6
        v3.TextColor3 = Theme.TextEmphasis.Color
        v3.TextTransparency = Theme.TextEmphasis.Transparency
        v3.FontFace = normalizeFontFace(v4.Tokens.Typography.BodySmall.Font)
        v3.TextXAlignment = Enum.TextXAlignment.Left
        v3.TextTruncate = Enum.TextTruncate.AtEnd
        v3.OpenTypeFeatures = if not GetFFlagLuaAppEnableOpenTypeSupport() then
            nil
        else
            OpenTypeSupport:getUserNameStylisticAlternative()
        v2.UserContext = createElement_16("TextLabel", v3)
        v1 = createElement_13("Frame", v13, v2)
    else
        local createElement_12 = React.createElement
        v13 = {LayoutOrder = 2, Size = UDim2.new(0, 80, 0, 10), radius = Radius.Small}
        v1 = createElement_12(Skeleton, v13)

        if not v1 then
            createElement_13 = React.createElement
            v13 = {
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, 0, 0, v6),
            }
            v2 = {
                ListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0, 4),
                    }
                ),
                StudioImage = v8
                    and React.createElement(
                        ImageSetLabel,
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            Image = u61,
                            ImageColor3 = Theme.TextDefault.Color,
                            ImageTransparency = Theme.TextDefault.Transparency,
                            Size = UDim2.new(0, v6, 0, v6),
                        }
                    ),
            }
            createElement_16 = React.createElement
            v3 = {
                BackgroundTransparency = 1,
                TextWrapped = true,
                LayoutOrder = 2,
                Size = UDim2.new(1, -v6, 0, v6),
                AutomaticSize = Enum.AutomaticSize.Y,
            }
            lastLocation = if friend.presence ~= UserModel.PresenceType.IN_GAME then
                if friend.presence ~= UserModel.PresenceType.ONLINE then
                    if friend.presence ~= UserModel.PresenceType.IN_STUDIO then
                        "@" .. friend.name
                    else
                        v7.inStudio
                else
                    v7.online
            else
                friend.lastLocation
            v3.Text = lastLocation
            v3.TextSize = v6
            v3.TextColor3 = Theme.TextEmphasis.Color
            v3.TextTransparency = Theme.TextEmphasis.Transparency
            v3.FontFace = normalizeFontFace(v4.Tokens.Typography.BodySmall.Font)
            v3.TextXAlignment = Enum.TextXAlignment.Left
            v3.TextTruncate = Enum.TextTruncate.AtEnd
            v3.OpenTypeFeatures = if not GetFFlagLuaAppEnableOpenTypeSupport() then
                nil
            else
                OpenTypeSupport:getUserNameStylisticAlternative()
            v2.UserContext = createElement_16("TextLabel", v3)
            v1 = createElement_13("Frame", v13, v2)
        end
    end

    v12.UserContextContainer = v1

    return createElement_8("Frame", v11, v12)
end