-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.DeveloperLockLabel
-- Decompile time: 2.18 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent.Parent
local GlobalConfig = require(Parent.GlobalConfig)
local withLocalization = require(Parent.Localization.withLocalization)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local u31 = t.strictInterface({Position = t.UDim2, Size = t.UDim2, AnchorPoint = t.Vector2})

return function(a1)
    -- Line: 20
    -- upvalues: GlobalConfig (val), u31 (val), withLocalization (val), Roact (val), ThemedTextLabel (val)
    if GlobalConfig.propValidation then
        assert((u31(a1)))
    end

    return withLocalization({lockedText = "CoreScripts.InGameMenu.GameSettings.LockedByDeveloper"})(function(a1)
        -- Line: 27
        -- upvalues: Roact (upval), ThemedTextLabel (upval)
        return Roact.createElement(
            ThemedTextLabel,
            {
                themeKey = "TextDefault",
                fontKey = "CaptionBody",
                TextTransparency = 0.5,
                Text = a1.lockedText,
                Size = UDim2.new(1, -72, 0.25, 0),
                Position = UDim2.new(0, 0, 1, 0),
                AnchorPoint = Vector2.new(0, 1),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Bottom,
            }
        )
    end)
end