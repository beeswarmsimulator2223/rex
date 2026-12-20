-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.WizardSpinner
-- Decompile time: 0.84 ms

local Parent = script:FindFirstAncestor("AmpV2Wizard").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Loading = Foundation.Loading
local IconSize = Foundation.Enums.IconSize

return function() -- Line: 17; upvalues: React (val), Loading (val), IconSize (val)
    return React.createElement(
        Loading,
        {
            size = IconSize.Medium,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
        }
    )
end