-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.FunctionalCountryCodeSelectorButton
-- Decompile time: 3.12 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Roact = require(Parent.Roact)
local Foundation = require(Parent.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local GetTextSize = require(Parent.Style).GetTextSize
local Colors = require(Parent.Style).Colors
local White = Colors.White
local Gray2 = Colors.Gray2

Roact.PureComponent:extend("CountryCodeSelectorButton")

local GetFFlagCountryCodeBoldPrefixEnabled = require(AuthCommon.Flags.GetFFlagCountryCodeBoldPrefixEnabled)
local useStyle = require(Parent.UIBlox).Core.Style.useStyle

require(AuthCommon.Common.Types)

return function(a1)
    -- Line: 29
    -- upvalues: GetFFlagCountryCodeBoldPrefixEnabled (val), Foundation (val), GetTextSize (val), useStyle (val)
    -- upvalues: Roact (val), normalizeFontFace (val), White (val), Gray2 (val)
    -- types: a1: table
    local v1
    local v2 = a1.CountryCode.localizedName or ""
    local v3 = "+" .. (a1.CountryCode.prefix or "")
    local TextSize = a1.ListButtonProps.TextSize
    local BoldPrefixEnabled = GetFFlagCountryCodeBoldPrefixEnabled() and a1.BoldPrefixEnabled
    local v4 = Foundation.Hooks.useTokens()
    local X = GetTextSize(v3, TextSize, v4.Typography.BodySmall.Font, Vector2.new(10000, 10000)).X
    local v5 = string.format("%s (%s)", v2, v3)
    local Size = a1.Size
    local LayoutOrder = a1.LayoutOrder
    local SelectionCallback = a1.ListButtonProps.SelectionCallback

    if not SelectionCallback then
        function SelectionCallback(a1) -- Line: 40
        end
    end

    local v6 = useStyle()

    if not BoldPrefixEnabled then
        v1 = {
            CountryName = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, -X, 1, 0),
                    Text = v2,
                    FontFace = normalizeFontFace(v4.Typography.BodySmall.Font),
                    TextColor3 = White,
                    TextSize = TextSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            ),
        }
        v1.CountryPrefix = Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                Text = v3,
                FontFace = normalizeFontFace(v4.Typography.BodySmall.Font),
                TextColor3 = Gray2,
                TextSize = TextSize,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }
        )
    else
        v1 = {
            FullText = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    Text = v5,
                    FontFace = normalizeFontFace(v4.Typography.BodySmall.Font),
                    TextColor3 = v6.Tokens.Color.Shift.Shift_400.Color3,
                    TextSize = TextSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            ),
        }
    end

    local createElement_4 = Roact.createElement
    local v7 = {Size = Size, BackgroundTransparency = 1, LayoutOrder = LayoutOrder, Text = ""}

    v7[Roact.Event.Activated] = function() -- Line: 85; upvalues: SelectionCallback (val), a1 (val)
        SelectionCallback(a1.CountryCode)
    end

    return createElement_4("TextButton", v7, v1)
end