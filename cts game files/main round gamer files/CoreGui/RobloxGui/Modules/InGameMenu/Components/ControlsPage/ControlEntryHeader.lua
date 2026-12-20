-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ControlsPage.ControlEntryHeader
-- Decompile time: 1.78 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent.Parent
local GlobalConfig = require(Parent.GlobalConfig)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local withLocalization = require(Parent.Localization.withLocalization)
local u30 = t.strictInterface({title = t.string, LayoutOrder = t.integer})

return function(a1)
    -- Line: 26
    -- upvalues: GlobalConfig (val), u30 (val), withLocalization (val), Roact (val), ThemedTextLabel (val)
    if GlobalConfig.propValidation then
        assert((u30(a1)))
    end

    return withLocalization({title = a1.title})(function(a1_2)
        -- Line: 33
        -- upvalues: Roact (upval), a1 (val), ThemedTextLabel (upval)
        return Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 45),
                LayoutOrder = a1.LayoutOrder,
            },
            {
                HeaderText = Roact.createElement(
                    ThemedTextLabel,
                    {
                        fontKey = "CaptionHeader",
                        themeKey = "TextMuted",
                        Text = a1_2.title,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Position = UDim2.new(0, 0, 0, 20),
                        Size = UDim2.new(1, 0, 0, 17),
                    }
                ),
            }
        )
    end)
end