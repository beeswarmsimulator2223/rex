-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Observable.Observable.ObservableValue
-- Decompile time: 2.49 ms

local Parent = script.Parent.Parent
local Signal = (require(Parent.AppCommonLib)).Signal
local u7 = {}
u7.__index = u7

local function defaultCompareFn(a1, a2) -- Line: 44
    return a1 == a2
end

function u7.new(a1, a2) -- Line: 48; upvalues: defaultCompareFn (val), Signal (val), u7 (val); types: a2: function?
    return (setmetatable(
        {
            _isEqual = if not a2 then defaultCompareFn else a2,
            _value = a1,
            _changeSignal = Signal.new(),
        },
        u7
    ))
end

function u7.get(a1) -- Line: 57
    return a1._value
end

function u7.set(a1, a2) -- Line: 61
    if not a1._isEqual(a1._value, a2) then
        a1._value = a2
        a1._changeSignal:fire(a2)
    end
end

function u7:connect(a2, a3) -- Line: 68
    local v1 = self._changeSignal:connect(a2)

    if a3 == true then
        a2(self._value)
    end

    return v1
end

function u7.__tostring(a1) -- Line: 77
    return "ObservableValue(" .. (tostring(a1._value)) .. ")"
end

return u7