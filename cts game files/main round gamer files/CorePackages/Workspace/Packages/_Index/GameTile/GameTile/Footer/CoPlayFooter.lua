-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Footer.CoPlayFooter
-- Decompile time: 5.76 ms

local Parent = script:FindFirstAncestor("GameTile").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UserLib = require(Parent.UserLib)
local Constants = UserLib.Utils.Constants
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions

local function u33(a1) -- Line: 24; upvalues: React (val)
    return React.createElement(
        React.Fragment,
        nil,
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 8)}
            ),
            Border = React.createElement(
                "UIStroke",
                {
                    Thickness = 2,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    Color = a1.Theme.BackgroundUIDefault.Color,
                    Transparency = a1.Theme.BackgroundUIDefault.Transparency,
                }
            ),
        }
    )
end

local function u34(a1, a2)
    -- Line: 38
    -- upvalues: getRbxthumbWithTypeSizeAndOptions (val), Constants (val), React (val), ImageSetLabel (val), u33 (val)
    -- upvalues: StyledTextLabel (val)
    local v1, v2, v3
    local v4 = {}

    if not a1 then
        return nil, nil
    end

    local v5 = 0

    for k, v in pairs(a1) do
        v5 = v5 + 1
        v3 = tostring(v)

        if v5 <= 3 then
            v1 = getRbxthumbWithTypeSizeAndOptions(v3, Constants.RbxthumbTypes.AvatarHeadShot, 100)
            v2 = "mini_avatar_" .. v3
            v4[v2] = (React.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 0,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, v5 * 16 / 2, 0.5, 0),
                    Size = UDim2.fromOffset(16, 16),
                    Image = v1,
                    BackgroundColor3 = Color3.fromRGB(209, 209, 209),
                    ZIndex = 4 - v5,
                },
                {u33(a2)}
            ))
        end
    end

    v4.online_indicator = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 0,
            ZIndex = 4,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 0, 0.5, 0),
            Size = UDim2.fromOffset(14, 14),
            BackgroundColor3 = Color3.fromRGB(0, 180, 109),
        },
        {
            u33(a2),
            InExperienceCounter = React.createElement(
                StyledTextLabel,
                {
                    lineHeight = 1,
                    richText = false,
                    colorStyle = a2.Theme.TextEmphasis,
                    fontStyle = a2.Font.Footer,
                    textXAlignment = Enum.TextXAlignment.Center,
                    size = UDim2.fromScale(1, 1),
                    text = tostring(v5),
                    textTruncate = Enum.TextTruncate.None,
                }
            ),
        }
    )

    return (React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
        },
        v4
    )), v5
end

return function(a1)
    -- Line: 99
    -- upvalues: useStyle (val), u34 (val), useLocalization (val), React (val), StyledTextLabel (val)
    -- types: a1: table
    local v1 = useStyle()
    local Font = v1.Font
    local v2, v3 = u34(a1.friends, v1)

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 6),
                }
            ),
            PresenceList = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    Size = UDim2.new(0, math.min(3, v3 or 0) * 16 / 2 + 16, 0, 22),
                },
                {ActiveFriends = v2}
            ),
            FriendsLabel = React.createElement(
                StyledTextLabel,
                {
                    lineHeight = 1,
                    richText = false,
                    layoutOrder = 2,
                    colorStyle = v1.Theme.TextMuted,
                    fontStyle = Font.CaptionHeader,
                    textXAlignment = Enum.TextXAlignment.Left,
                    size = UDim2.new(1, -40, 0, Font.BaseSize * Font.CaptionHeader.RelativeSize),
                    text = (useLocalization({friendsText = "CommonUI.Features.Label.Friends"})).friendsText,
                    textTruncate = Enum.TextTruncate.AtEnd,
                }
            ),
        }
    )
end