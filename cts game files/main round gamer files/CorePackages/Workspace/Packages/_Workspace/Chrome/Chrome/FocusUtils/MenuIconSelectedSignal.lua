-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Chrome.Chrome.FocusUtils.MenuIconSelectedSignal
-- Decompile time: 1.57 ms

local Parent = script.Parent.Parent.Parent
local Signal = (require(Parent.AppCommonLib)).Signal
local u8 = {}
u8.__index = u8

function u8.new() -- Line: 17; upvalues: Signal (val), u8 (val)
    return (setmetatable(
        {_value = false, _changeSignal = Signal.new()},
        u8
    ))
end

function u8.get(a1) -- Line: 24
    return a1._value
end

function u8.set(a1, a2) -- Line: 28; types: a1: table, a2: boolean
    if a1._value ~= a2 then
        a1._value = a2
        a1._changeSignal:fire(a2)
    end
end

function u8:connect(a2, a3) -- Line: 35
    local v1 = self._changeSignal:connect(a2)

    if a3 == true then
        a2(self._value)
    end

    return v1
end

return u8.new()