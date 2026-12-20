-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Presentation.DropDownPlayerHeader
-- Decompile time: 9.87 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local UserLib = require(CorePackages.Workspace.Packages.UserLib)
local Cryo = require(CorePackages.Packages.Cryo)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Parent = script.Parent.Parent
local Connection = Parent.Connection
local WithLayoutValues = (require(Connection.LayoutValues)).WithLayoutValues
local FFlagPlayerListFixDropDownVerifiedBadgeSize = require(Parent.Parent.Flags.FFlagPlayerListFixDropDownVerifiedBadgeSize)
local useVerifiedBadge = require(CorePackages.Workspace.Packages.UserProfiles).Hooks.useVerifiedBadge
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableVerifiedBadgeStore = SharedFlags.FFlagEnableVerifiedBadgeStore
local FFlagCoreUiMigrateUIBloxToFoundation = SharedFlags.FFlagCoreUiMigrateUIBloxToFoundation
local EmojiTextLabel = UIBlox.Core.Text.EmojiTextLabel
local Emoji = UIBlox.App.Emoji.Enum.Emoji
local u76 = Roact.PureComponent:extend("DropDownPlayerHeader")
u76.validateProps = t.strictInterface({player = t.instanceIsA("Player"), showVerifiedBadge = t.optional(t.boolean)})

function u76.render(a1)
    -- Line: 43
    -- upvalues: WithLayoutValues (val), withFoundationOrUIBloxStyle (val), FFlagEnableVerifiedBadgeStore (val)
    -- upvalues: UserLib (val), Cryo (val), FFlagPlayerListFixDropDownVerifiedBadgeSize (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Roact (val), EmojiTextLabel (val), Emoji (val)
    -- upvalues: normalizeFontFace (val)
    return WithLayoutValues(function(a1_2)
        -- Line: 44
        -- upvalues: withFoundationOrUIBloxStyle (upval), a1 (val), FFlagEnableVerifiedBadgeStore (upval)
        -- upvalues: UserLib (upval), Cryo (upval), FFlagPlayerListFixDropDownVerifiedBadgeSize (upval)
        -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), Roact (upval), EmojiTextLabel (upval), Emoji (upval)
        -- upvalues: normalizeFontFace (upval)
        return withFoundationOrUIBloxStyle(
            function(a1) -- Line: 45
                return {
                    Tokens = a1,
                    Theme = {
                        Divider = {
                            Color = a1.Color.Stroke.Emphasis.Color3,
                            Transparency = a1.Color.Stroke.Emphasis.Transparency,
                        },
                        TextEmphasis = {
                            Color = a1.Color.Content.Emphasis.Color3,
                            Transparency = a1.Color.Content.Emphasis.Transparency,
                        },
                        TextMuted = {
                            Color = a1.Color.Content.Muted.Color3,
                            Transparency = a1.Color.Content.Muted.Transparency,
                        },
                    },
                    Font = {
                        BaseSize = 1,
                        CaptionHeader = {
                            Font = a1.Typography.CaptionLarge.Font,
                            RelativeSize = a1.Typography.CaptionLarge.FontSize,
                        },
                        Footer = {
                            Font = a1.Typography.CaptionSmall.Font,
                            RelativeSize = a1.Typography.CaptionSmall.FontSize,
                        },
                        Header2 = {
                            Font = a1.Typography.TitleLarge.Font,
                            RelativeSize = a1.Typography.TitleLarge.FontSize,
                            FontSize = a1.Typography.TitleLarge.FontSize,
                            LineHeight = a1.Typography.TitleLarge.LineHeight,
                            LetterSpacing = a1.Typography.TitleLarge.LetterSpacing,
                        },
                    },
                }
            end,
            function(a1_3)
                -- Line: 81
                -- upvalues: a1 (upval), FFlagEnableVerifiedBadgeStore (upval), UserLib (upval), Cryo (upval)
                -- upvalues: FFlagPlayerListFixDropDownVerifiedBadgeSize (upval)
                -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), Roact (upval), a1_2 (val)
                -- upvalues: EmojiTextLabel (upval), Emoji (upval), normalizeFontFace (upval)
                local player = a1.props.player
                local showVerifiedBadge = if not FFlagEnableVerifiedBadgeStore then
                    UserLib.Utils.isPlayerVerified(player)
                else
                    a1.props.showVerifiedBadge
                local join = Cryo.Dictionary.join
                local Header2 = a1_3.Font.Header2
                local v1 = {Font = a1_3.Tokens.Typography.TitleLarge.Font}
                v1.RelativeSize = if not FFlagPlayerListFixDropDownVerifiedBadgeSize then
                    nil
                else
                    if not FFlagCoreUiMigrateUIBloxToFoundation then nil else Cryo.None
                local v2 = join(Header2, v1)
                local createElement = Roact.createElement
                local v3 = {
                    BackgroundTransparency = 1,
                    Text = "",
                    LayoutOrder = 0,
                    Selectable = false,
                    Size = UDim2.new(1, 0, 0, a1_2.DropDownHeaderSizeY),
                }
                local v4 = {}
                local createElement_2 = Roact.createElement
                local v5 = {
                    BackgroundTransparency = 1,
                    Image = "rbxasset://textures/ui/PlayerList/NewAvatarBackground.png",
                    ImageTransparency = 0,
                    Size = UDim2.new(1, 0, 0, a1_2.DropDownHeaderBackgroundSize),
                    Position = UDim2.new(0, 0, 1, 0),
                    AnchorPoint = Vector2.new(0, 1),
                }
                local v6 = {}
                local createElement_3 = Roact.createElement
                local v7 = {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, -124, 1, 0),
                    Position = UDim2.new(0, 107, 0, 0),
                }
                local v8 = {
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
                local v9 = showVerifiedBadge
                    and Roact.createElement(
                        EmojiTextLabel,
                        {
                            fluidSizing = false,
                            LayoutOrder = 1,
                            BackgroundTransparency = 1,
                            TextScaled = true,
                            fontStyle = v2,
                            colorStyle = a1_3.Theme.TextEmphasis,
                            emoji = Emoji.Verified,
                            maxSize = Vector2.new(a1_2.PlayerDropDownSizeX - 124, 22),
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
                            TextScaled = true,
                            Size = UDim2.new(1, 0, 0, 22),
                            Text = player.DisplayName,
                            FontFace = normalizeFontFace(a1_3.Tokens.Typography.TitleLarge.Font),
                            TextSize = a1_3.Font.BaseSize * a1_3.Font.Header2.RelativeSize,
                            TextColor3 = a1_3.Theme.TextEmphasis.Color,
                            TextTransparency = a1_3.Theme.TextEmphasis.Transparency,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                        },
                        {
                            SizeConstraint = Roact.createElement(
                                "UITextSizeConstraint",
                                {
                                    MaxTextSize = a1_3.Font.BaseSize * a1_3.Font.Header2.RelativeSize,
                                    MinTextSize = a1_3.Font.BaseSize * a1_3.Font.Footer.RelativeSize,
                                }
                            ),
                        }
                    )
                v8.DisplayName = v9
                v8.PlayerName = Roact.createElement(
                    "TextLabel",
                    {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        TextScaled = true,
                        Size = UDim2.new(1, 0, 0, 22),
                        Text = "@" .. player.Name,
                        FontFace = normalizeFontFace(a1_3.Tokens.Typography.CaptionLarge.Font),
                        TextSize = a1_3.Font.BaseSize * a1_3.Font.CaptionHeader.RelativeSize,
                        TextColor3 = a1_3.Theme.TextMuted.Color,
                        TextTransparency = a1_3.Theme.TextMuted.Transparency,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                    },
                    {
                        SizeConstraint = Roact.createElement(
                            "UITextSizeConstraint",
                            {
                                MaxTextSize = a1_3.Font.BaseSize * a1_3.Font.CaptionHeader.RelativeSize,
                                MinTextSize = a1_3.Font.BaseSize * a1_3.Font.Footer.RelativeSize,
                            }
                        ),
                    }
                )
                v6.TextContainerFrame = createElement_3("Frame", v7, v8)
                v4.Background = createElement_2("ImageLabel", v5, v6)
                v4.AvatarImage = Roact.createElement(
                    "ImageLabel",
                    {
                        BackgroundTransparency = 1,
                        ZIndex = 2,
                        Position = UDim2.new(0, 56, 0, 0),
                        Size = UDim2.new(0, a1_2.DropDownHeaderSizeY, 0, a1_2.DropDownHeaderSizeY),
                        AnchorPoint = Vector2.new(0.5, 0),
                        Image = "rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=150&h=150",
                    }
                )
                v4.Divider = not a1.props.lastButton
                    and Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            ZIndex = 3,
                            Size = UDim2.new(1, 0, 0, 1),
                            Position = UDim2.new(0, 0, 1, 0),
                            AnchorPoint = Vector2.new(0, 1),
                            BackgroundTransparency = a1_3.Theme.Divider.Transparency,
                            BackgroundColor3 = a1_3.Theme.Divider.Color,
                        }
                    )

                return createElement("TextButton", v3, v4)
            end
        )
    end)
end

if FFlagEnableVerifiedBadgeStore then
    return function(a1) -- Line: 199; upvalues: useVerifiedBadge (val), Roact (val), u76 (val), Cryo (val)
        return Roact.createElement(
            u76,
            Cryo.Dictionary.join(
                a1,
                {showVerifiedBadge = useVerifiedBadge(a1.player)}
            )
        )
    end
end

return u76