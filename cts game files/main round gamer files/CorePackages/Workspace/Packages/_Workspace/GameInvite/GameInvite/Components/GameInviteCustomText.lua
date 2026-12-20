-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteCustomText
-- Decompile time: 2.91 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local GameInviteConstants = require(GameInvite.GameInviteConstants)
local useStyle = UIBlox.Core.Style.useStyle
local SidePadding = GameInviteConstants.Layout.SidePadding

return function(a1)
    -- Line: 19
    -- upvalues: useStyle (val), React (val), SidePadding (val), normalizeFontFace (val)
    -- types: a1: table
    local v1 = useStyle()
    local Theme = v1.Theme
    local Font = v1.Font

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Size = a1.size,
            LayoutOrder = a1.layoutOrder,
        },
        {
            UIPadding = React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, SidePadding),
                    PaddingRight = UDim.new(0, SidePadding),
                }
            ),
            CustomText = React.createElement(
                "TextLabel",
                {
                    TextWrapped = true,
                    BackgroundTransparency = 1,
                    Text = a1.promptMessage,
                    TextSize = Font.BaseSize * Font.Body.RelativeSize,
                    TextColor3 = Theme.TextEmphasis.Color,
                    TextTransparency = Theme.TextEmphasis.Transparency,
                    FontFace = normalizeFontFace(v1.Tokens.Typography.BodyLarge.Font),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Size = UDim2.new(1, 0, 1, 0),
                }
            ),
        }
    )
end