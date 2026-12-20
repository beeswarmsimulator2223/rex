-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils
-- Decompile time: 5.11 ms

local ExternalEventConnection = require(script.ExternalEventConnection)
local validatePropsWithForwardRef = require(script.validatePropsWithForwardRef)
local isGamepadInput = require(script.isGamepadInput)
local wasLastInputGamepad = require(script.wasLastInputGamepad)
local withIsGamepadInput = require(script.withIsGamepadInput)
local Components = require(script.Components)
local Hooks = require(script.Hooks)
local Profiling = require(script.Profiling)

require(script.types)

return {
    Components = Components,
    Hooks = Hooks,
    Profiling = Profiling,
    ExternalEventConnection = ExternalEventConnection,
    validatePropsWithForwardRef = validatePropsWithForwardRef,
    isGamepadInput = isGamepadInput,
    wasLastInputGamepad = wasLastInputGamepad,
    withIsGamepadInput = withIsGamepadInput,
    getTestId = (require(script.TestIdUtils)).getTestId,
    combineReactTags = (require(script.TagUtils)).combineReactTags,
    ["jest.config"] = script["jest.config"],
}