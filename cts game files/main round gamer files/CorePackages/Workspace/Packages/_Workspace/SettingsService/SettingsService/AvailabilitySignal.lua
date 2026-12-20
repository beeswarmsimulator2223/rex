-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SettingsService.SettingsService.AvailabilitySignal
-- Decompile time: 1.20 ms

local Parent = script.Parent
require(Parent.Types)

local ValueChangedSignal = require(Parent.ValueChangedSignal)
local v1 = {}
v1.__index = v1

function v1.new(a1) -- Line: 18; upvalues: ValueChangedSignal (val); types: a1: boolean
    return ValueChangedSignal.new(a1)
end

return v1