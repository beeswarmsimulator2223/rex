-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CustomForms.CustomForms
-- Decompile time: 0.44 ms

local getSduiCustomFormVerticalRegistry = require(script.Sdui.getSduiCustomFormVerticalRegistry)
local registerCustomForms = require(script.Sdui.registerCustomForms)

return {
    ["jest.config"] = script["jest.config"],
    registerCustomFormActions = registerCustomForms.registerCustomFormActions,
    registerCustomFormComponents = registerCustomForms.registerCustomFormComponents,
    getSduiCustomFormVerticalRegistry = getSduiCustomFormVerticalRegistry,
}