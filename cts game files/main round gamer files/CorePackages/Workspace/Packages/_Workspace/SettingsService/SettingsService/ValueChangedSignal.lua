-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SettingsService.SettingsService.ValueChangedSignal
-- Decompile time: 1.81 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Signal = (require(Parent.AppCommonLib)).Signal

require(Parent_2.Types)

local u10 = {}
u10.__index = u10

function u10.new(a1) -- Line: 29; upvalues: Signal (val), u10 (val)
    return (setmetatable(
        {_value = a1, _changeSignal = Signal.new()},
        u10
    ))
end

function u10.get(a1) -- Line: 36
    return a1._value
end

function u10.set(a1, a2) -- Line: 40
    if a1._value ~= a2 then
        a1._value = a2
        a1._changeSignal:fire(a2)
    end
end

function u10.signal(a1) -- Line: 47
    return a1._changeSignal
end

function u10:connect(a2, a3) -- Line: 51
    local v1 = self._changeSignal:connect(a2)

    if a3 == true then
        a2(self._value)
    end

    return v1
end

return u10