-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Menu.StyleDefaults
-- Decompile time: 1.83 ms

local Parent_2 = script.Parent.Parent.Parent
require(Parent_2.App.Style.StyleTypes)

return {
    getBaseMenuDefaultTokens = function(a1) -- Line: 27
        assert(a1.Tokens ~= nil, "Design token support is not enabled!")
        return {
            elementHeight = a1.Tokens.Size.Size_1400,
            borderCornerRadius = a1.Tokens.Radius.Medium,
            background = {
                Color = a1.Tokens.Color.Surface.Surface_300.Color3,
                Transparency = a1.Tokens.Color.Surface.Surface_300.Transparency,
            },
        }
    end,
    getCellDefaultTokens = function(a1) -- Line: 7
        assert(a1.Tokens ~= nil, "Design token support is not enabled!")
        return {
            iconSize = a1.Tokens.Size.Size_800,
            selectedIconSize = a1.Tokens.Size.Size_800,
            iconPaddingLeft = a1.Tokens.Size.Size_300,
            textPadding = {
                left = a1.Tokens.Size.Size_300,
                right = a1.Tokens.Size.Size_300,
            },
            fontStyle = {
                Font = a1.Tokens.Typography.TitleLarge.Font,
                RelativeSize = a1.Tokens.Typography.TitleLarge.FontSize / a1.Font.BaseSize,
                RelativeMinSize = a1.Tokens.Typography.TitleLarge.FontSize / a1.Font.BaseSize,
            },
            dividerSize = a1.Tokens.Stroke.Standard,
            selectedIconPaddingRight = a1.Tokens.Size.Size_300,
        }
    end,
    getDropdownMenuCellDefaultTokens = function(a1) -- Line: 39
        return {
            iconSize = a1.Tokens.Size.Size_900,
            containerPadding = {
                left = a1.Tokens.Size.Size_400,
                right = a1.Tokens.Size.Size_600,
            },
            textFont = a1.Tokens.Typography.TitleLarge,
            iconTextSpacing = a1.Tokens.Size.Size_400,
            border = {
                cornerRadius = a1.Tokens.Radius.Medium,
                size = a1.Tokens.Stroke.Standard,
            },
        }
    end,
    getDropdownMenuDefaultTokens = function(a1) -- Line: 55
        return {
            height = UDim.new(0, a1.Tokens.Size.Size_1200),
            menuStateColors = {
                buttonDefault = {
                    Color = a1.Tokens.Color.ActionSubtle.Border.Color3,
                    Transparency = a1.Tokens.Color.ActionSubtle.Border.Transparency,
                },
                contentDefault = {
                    Color = a1.Tokens.Color.Content.Default.Color3,
                    Transparency = a1.Tokens.Color.Content.Default.Transparency,
                },
                alert = {
                    Color = a1.Tokens.Color.ActionAlert.Border.Color3,
                    Transparency = a1.Tokens.Color.ActionAlert.Border.Transparency,
                },
            },
        }
    end,
}