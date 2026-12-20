-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.PresentationMobile.DropDownPlayerHeader
-- Decompile time: 14.47 ms

local err
local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local UserLib = require(CorePackages.Workspace.Packages.UserLib)
local useLayoutValues = require(CorePackages.Workspace.Packages.PlayerList).Common.useLayoutValues
local withStyle = UIBlox.Style.withStyle
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local Image = Foundation.Image
local Text = Foundation.Text
local Connection = script.Parent.Parent.Connection
local WithLayoutValues = (require(Connection.LayoutValues)).WithLayoutValues
local UserProfiles = require(CorePackages.Workspace.Packages.UserProfiles)
local useVerifiedBadge = UserProfiles.Hooks.useVerifiedBadge
local EmojiTextLabel = UIBlox.Core.Text.EmojiTextLabel
local Emoji = UIBlox.App.Emoji.Enum.Emoji
local FFlagEnableVerifiedBadgeStore = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableVerifiedBadgeStore
_, err = pcall(function() -- Line: 34
    return game:GetService("PlatformFriendsService")
end)
local u82 = Roact.PureComponent:extend("DropDownPlayerHeader")
u82.validateProps = t.strictInterface({
    player = t.instanceIsA("Player"),
    transparency = t.any,
    contentVisible = t.boolean,
    layoutValues = t.optional(t.table),
    tokens = t.optional(t.table),
    showVerifiedBadge = t.optional(t.boolean),
    platformName = t.optional(t.string),
    platformProfileId = t.optional(t.string),
    canShowPlatformProfile = t.optional(t.boolean),
})

function u82.render(a1)
    -- Line: 53
    -- upvalues: WithLayoutValues (val), withStyle (val), FFlagEnableVerifiedBadgeStore (val), UserLib (val)
    -- upvalues: Roact (val), EmojiTextLabel (val), Cryo (val), Emoji (val), normalizeFontFace (val), View (val)
    -- upvalues: err (val), Image (val), Text (val)
    return WithLayoutValues(function(a1_2)
        -- Line: 54
        -- upvalues: withStyle (upval), a1 (val), FFlagEnableVerifiedBadgeStore (upval), UserLib (upval), Roact (upval)
        -- upvalues: EmojiTextLabel (upval), Cryo (upval), Emoji (upval), normalizeFontFace (upval), View (upval)
        -- upvalues: err (upval), Image (upval), Text (upval)
        return (withStyle(function(a1_3)
            -- Line: 55
            -- upvalues: a1_2 (ref), a1 (upval), FFlagEnableVerifiedBadgeStore (upval), UserLib (upval), Roact (upval)
            -- upvalues: EmojiTextLabel (upval), Cryo (upval), Emoji (upval), normalizeFontFace (upval), View (upval)
            -- upvalues: err (upval), Image (upval), Text (upval)
            a1_2 = a1.props.layoutValues
            local tokens = a1.props.tokens
            local Size_3000 = tokens.Size.Size_3000
            local Size_500 = tokens.Size.Size_500
            local player = a1.props.player
            local showVerifiedBadge = if not FFlagEnableVerifiedBadgeStore then
                UserLib.Utils.isPlayerVerified(player)
            else
                a1.props.showVerifiedBadge
            local platformName = a1.props.platformName and a1.props.platformName ~= ""
            local canShowPlatformProfile = a1.props.canShowPlatformProfile
            local createElement = Roact.createElement
            local v1 = {
                BackgroundTransparency = 1,
                Text = "",
                LayoutOrder = 0,
                Selectable = false,
                Size = UDim2.new(1, 0, 0, a1_2.DropDownHeaderSizeY),
            }
            local v2 = {}
            local createElement_2 = Roact.createElement
            local v3 = {
                BackgroundTransparency = 1,
                Image = "rbxasset://textures/ui/PlayerList/NewAvatarBackground.png",
                ImageTransparency = a1.props.transparency,
                Size = UDim2.new(1, 0, 0, a1_2.DropDownHeaderBackgroundSize),
                Position = UDim2.new(0, 0, 1, 0),
                AnchorPoint = Vector2.new(0, 1),
            }
            local v4 = {}
            local createElement_3 = Roact.createElement
            local v5 = {
                BackgroundTransparency = 1,
                Visible = a1.props.contentVisible,
                Size = UDim2.new(1, -Size_3000, 1, 0),
                Position = UDim2.new(0, tokens.Size.Size_2700, 0, 0),
            }
            local v6 = {
                Layout = Roact.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Vertical,
                        Padding = UDim.new(0, 0),
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
            }
            local v7 = showVerifiedBadge
                and Roact.createElement(
                    EmojiTextLabel,
                    {
                        fluidSizing = false,
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        fontStyle = Cryo.Dictionary.join(
                            a1_3.Font.Header2,
                            {Font = a1_3.Tokens.Typography.TitleLarge.Font}
                        ),
                        colorStyle = a1_3.Theme.TextEmphasis,
                        emoji = Emoji.Verified,
                        maxSize = Vector2.new(a1_2.PlayerDropDownSizeXMobile - Size_3000, Size_500),
                        TextSize = a1_2.DropDownHeaderDisplayNameTextSize,
                        AutomaticSize = Enum.AutomaticSize.X,
                        Text = player.DisplayName,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                    }
                )
                or Roact.createElement(
                    "TextLabel",
                    {
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, Size_500),
                        Text = player.DisplayName,
                        FontFace = normalizeFontFace(a1_3.Tokens.Typography.TitleLarge.Font),
                        TextSize = a1_2.DropDownHeaderDisplayNameTextSize,
                        TextColor3 = a1_3.Theme.TextEmphasis.Color,
                        TextTransparency = a1_3.Theme.TextEmphasis.Transparency,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                    }
                )
            v6.DisplayName = v7
            local createElement_7 = Roact.createElement
            local v8 = {
                LayoutOrder = 2,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, Size_500),
                Text = "@" .. player.Name,
                FontFace = normalizeFontFace(a1_3.Tokens.Typography.CaptionLarge.Font),
                TextSize = a1_2.DropDownHeaderPlayerNameTextSize,
                TextColor3 = a1_3.Theme.TextMuted.Color,
                TextTransparency = a1_3.Theme.TextMuted.Transparency,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }
            v6.PlayerName = createElement_7("TextLabel", v8)
            v7 = platformName

            if v7 then
                local createElement_8 = Roact.createElement
                v8 = {
                    LayoutOrder = 3,
                    tag = "row align-y-center gap-xsmall radius-small",
                    Size = UDim2.new(1, 0, 0, Size_500),
                    onActivated = if not canShowPlatformProfile then
                        nil
                    else
                        function() -- Line: 143; upvalues: a1 (upval), err (upval)
                            local platformProfileId = a1.props.platformProfileId

                            if err and platformProfileId and platformProfileId ~= "" then
                                err:ShowProfile(platformProfileId)
                            end
                        end,
                }
                local v9 = {}
                local createElement_9 = Roact.createElement
                local v10 = {
                    LayoutOrder = 1,
                    Image = "rbxasset://textures/ui/Shell/Icons/PlatformLogo@3x.png",
                    tag = "size-400",
                    imageStyle = {
                        Color3 = a1_3.Theme.TextMuted.Color,
                        Transparency = if not canShowPlatformProfile then 0.4 else 0,
                    },
                }
                v9.PlatformIcon = createElement_9(Image, v10)
                local createElement_10 = Roact.createElement
                v10 = {
                    LayoutOrder = 2,
                    tag = "auto-y fill text-align-x-left text-truncate-end",
                    Text = a1.props.platformName,
                    fontStyle = {
                        Font = a1_3.Font.CaptionHeader.Font,
                        FontSize = a1_2.DropDownHeaderPlayerNameTextSize,
                    },
                }
                local v11 = {Color3 = a1_3.Theme.TextMuted.Color}
                local Transparency = if not canShowPlatformProfile then
                    math.clamp(a1_3.Theme.TextMuted.Transparency + 0.3, 0, 1)
                else
                    a1_3.Theme.TextMuted.Transparency
                v11.Transparency = Transparency
                v10.textStyle = v11
                v9.PlatformNameButton = createElement_10(Text, v10)
                v7 = createElement_8(View, v8, v9)
            end

            v6.PlatformName = v7
            v4.TextContainerFrame = createElement_3("Frame", v5, v6)
            v2.Background = createElement_2("ImageLabel", v3, v4)
            v2.AvatarImage = Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    Position = UDim2.new(0, tokens.Size.Size_1400, 0, 0),
                    Size = UDim2.new(0, a1_2.DropDownHeaderSizeY, 0, a1_2.DropDownHeaderSizeY),
                    AnchorPoint = Vector2.new(0.5, 0),
                    ImageTransparency = a1.props.transparency,
                    Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(player.UserId),
                }
            )
            v2.Divider = not a1.props.lastButton
                and Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        ZIndex = 3,
                        Size = UDim2.new(1, 0, 0, 1),
                        Position = UDim2.new(0, 0, 1, 0),
                        AnchorPoint = Vector2.new(0, 1),
                        Visible = a1.props.contentVisible,
                        BackgroundTransparency = a1_3.Theme.Divider.Transparency,
                        BackgroundColor3 = a1_3.Theme.Divider.Color,
                    }
                )

            return createElement("TextButton", v1, v2)
        end))
    end)
end

return function(a1)
    -- Line: 206
    -- upvalues: useLayoutValues (val), useTokens (val), FFlagEnableVerifiedBadgeStore (val), useVerifiedBadge (val)
    -- upvalues: UserProfiles (val), err (val), Roact (val), u82 (val), Cryo (val)
    local v1 = useLayoutValues()
    local v2 = useTokens()
    local v3 = if not FFlagEnableVerifiedBadgeStore then nil else useVerifiedBadge(a1.player)
    local v4 = nil
    local v5 = nil
    local v6 = tostring(a1.player.UserId)
    local v7 = UserProfiles.Hooks.useUserProfilesFetch({
        userIds = {v6},
        query = UserProfiles.Queries.userProfilesDisplayUserPlatformNamesByUserIds,
    })

    if v7.data then
        v4 = UserProfiles.Selectors.getPlatformNameFromId(v7.data, v6)
        v5 = UserProfiles.Selectors.getPlatformProfileIdFromId(v7.data, v6)
    end

    return Roact.createElement(
        u82,
        Cryo.Dictionary.join(
            a1,
            {
                layoutValues = v1,
                tokens = v2,
                showVerifiedBadge = if not FFlagEnableVerifiedBadgeStore then nil else v3,
                platformName = v4,
                platformProfileId = v5,
                canShowPlatformProfile = game:GetEngineFeature("PlatformFriendsService")
                    and game:GetEngineFeature("PlatformFriendsProfile")
                        and err and err:IsProfileEnabled() and v5 and v5 ~= "",
            }
        )
    )
end