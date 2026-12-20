-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.CategoryHeader
-- Decompile time: 1.86 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent.Parent
local GlobalConfig = require(Parent.GlobalConfig)
local ThemedTextLabel = require(script.Parent.Parent.ThemedTextLabel)
local withLocalization = require(Parent.Localization.withLocalization)
local u32 = t.strictInterface({LayoutOrder = t.integer, localizationKey = t.string})

return function(a1)
    -- Line: 20
    -- upvalues: GlobalConfig (val), u32 (val), Roact (val), withLocalization (val), ThemedTextLabel (val)
    if GlobalConfig.propValidation then
        assert((u32(a1)))
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.new(1, 0, 0, 36),
        },
        {
            Label = withLocalization({text = a1.localizationKey})(function(a1)
                -- Line: 32
                -- upvalues: Roact (upval), ThemedTextLabel (upval)
                return Roact.createElement(
                    ThemedTextLabel,
                    {
                        fontKey = "Footer",
                        themeKey = "TextEmphasis",
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Size = UDim2.new(1, -48, 0, 14),
                        Text = a1.text,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        TextXAlignment = Enum.TextXAlignment.Left,
                    }
                )
            end),
        }
    )
end