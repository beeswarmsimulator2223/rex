-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.DateTimePicker
-- Decompile time: 0.85 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local DateTimePickerBeta = require(script.Parent.DateTimePickerBeta)

require(script.Parent.DateTimePickerProps)

local DateTimePickerVariant = require(Foundation.Enums.DateTimePickerVariant)
local withDefaults = require(Foundation.Utility.withDefaults)
local u27 = {testId = "--foundation-date-time-picker", variant = DateTimePickerVariant.Single}

return React.memo(function(a1)
    -- Line: 18
    -- upvalues: React (val), DateTimePickerBeta (val), withDefaults (val), u27 (val)
    return React.createElement(DateTimePickerBeta, withDefaults(a1, u27))
end)