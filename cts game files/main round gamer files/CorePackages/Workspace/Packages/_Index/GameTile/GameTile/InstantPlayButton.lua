-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.InstantPlayButton
-- Decompile time: 1.55 ms

local Parent = script:FindFirstAncestor("GameTile").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local useLocalization = require(Parent.Localization).Hooks.useLocalization

return React.memo(function(a1)
    -- Line: 20
    -- upvalues: useLocalization (val), React (val), Button (val), IconName (val), ButtonVariant (val), InputSize (val)
    -- upvalues: FillBehavior (val)
    -- types: a1: table
    return React.createElement(
        Button,
        {
            icon = if not a1.showIcon then nil else IconName.PlayXlarge,
            text = if not a1.showText then
                nil
            else
                (useLocalization({play = "Feature.ExperienceDetails.PlayButtonText.Play"})).play,
            variant = ButtonVariant.SoftEmphasis,
            size = InputSize.Small,
            fillBehavior = FillBehavior.Fill,
            onActivated = a1.onActivated,
        }
    )
end)