-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Service.ChromeUtils
-- Decompile time: 6.87 ms

local CorePackages = game:GetService("CorePackages")
local StarterGui = game:GetService("StarterGui")
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local Signal = require(CorePackages.Workspace.Packages.AppCommonLib).Signal

require(CorePackages.Workspace.Packages.Chrome)

local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local u27 = {Unavailable = 0, Loading = 1, Available = 2, Pinned = 3}
local u28 = {}
u28.__index = u28

function u28.new(a1)
    -- Line: 28
    -- upvalues: u27 (val), FFlagEnableConsoleExpControls (val), Signal (val), u28 (val)
    -- types: a1: number
    return (setmetatable(
        {
            _state = a1 or u27.Unavailable,
            _forceUnavailable = if not FFlagEnableConsoleExpControls then nil else false,
            _changeSignal = Signal.new(),
        },
        u28
    ))
end

function u28:connect(a2) -- Line: 37
    return self._changeSignal:connect(a2)
end

function u28:set(a2) -- Line: 41; upvalues: FFlagEnableConsoleExpControls (val); types: self: table, a2: number
    if self._state ~= a2 then
        self._state = a2

        if not FFlagEnableConsoleExpControls or not self._forceUnavailable then
            self._changeSignal:fire(a2)
        end
    end
end

function u28.get(a1) -- Line: 50; upvalues: FFlagEnableConsoleExpControls (val), u27 (val)
    if FFlagEnableConsoleExpControls and a1._forceUnavailable then
        return u27.Unavailable
    end

    return a1._state
end

function u28:available() -- Line: 58; upvalues: u27 (val)
    self:set(u27.Available)
end

function u28.loading(a1) -- Line: 62; upvalues: u27 (val)
    a1:set(u27.Loading)
end

function u28:unavailable() -- Line: 66; upvalues: u27 (val)
    self:set(u27.Unavailable)
end

function u28.pinned(a1) -- Line: 70; upvalues: u27 (val)
    a1:set(u27.Pinned)
end

function u28.forceUnavailable(a1) -- Line: 74; upvalues: FFlagEnableConsoleExpControls (val), u27 (val)
    if FFlagEnableConsoleExpControls and not a1._forceUnavailable then
        a1._forceUnavailable = true

        if a1._state ~= u27.Unavailable then
            a1._changeSignal:fire(u27.Unavailable)
        end
    end
end

function u28.unforceUnavailable(a1) -- Line: 84; upvalues: FFlagEnableConsoleExpControls (val), u27 (val)
    if FFlagEnableConsoleExpControls and a1._forceUnavailable then
        a1._forceUnavailable = false

        if a1._state ~= u27.Unavailable then
            a1._changeSignal:fire(a1._state)
        end
    end
end

local u39 = {}
u39.__index = u39

function u39.new(a1) -- Line: 97; upvalues: Signal (val), u39 (val); types: a1: boolean?
    return (setmetatable(
        {
            _value = {type = "empty"},
            _changeSignal = Signal.new(),
            _excludeFromTotalCounts = a1 or false,
        },
        u39
    ))
end

function u39.setExcludeFromTotalCounts(a1, a2) -- Line: 106; types: a1: table, a2: boolean
    a1._excludeFromTotalCounts = a2
end

function u39.excludeFromTotalCounts(a1) -- Line: 110
    return a1._excludeFromTotalCounts
end

function u39:connect(a2) -- Line: 114; types: self: table, a2: function
    return self._changeSignal:connect(a2)
end

function u39.get(a1) -- Line: 118
    return a1._value
end

function u39.clear(a1) -- Line: 122
    if a1._value and a1._value.type ~= "empty" then
        a1._value = {type = "empty"}
        a1._changeSignal:fire(a1._value)
    end
end

function u39.fireCount(a1, a2) -- Line: 129; types: a1: table, a2: number
    local v1 = {type = "count", value = a2}

    if a1._value ~= v1 then
        a1._value = v1
        a1._changeSignal:fire(a1._value)
    end
end

function u39.isEmpty(a1) -- Line: 137
    return a1._value and a1._value.type == "empty"
end

local u48 = {}
u48.__index = u48

function u48.new(a1) -- Line: 146; upvalues: Signal (val), u48 (val)
    return (setmetatable(
        {_value = a1, _changeSignal = Signal.new()},
        u48
    ))
end

function u48.get(a1) -- Line: 153
    return a1._value
end

function u48.setMomentary(a1, a2, a3, a4) -- Line: 157; types: a3: number
    if a1._value ~= a2 then
        a1._value = a2
        a1._changeSignal:fire(a2)
    end

    local _momentaryClearThread = a1._momentaryClearThread

    if _momentaryClearThread then
        task.cancel(_momentaryClearThread)
    end

    a1._momentaryClearThread = task.delay(
        a3,
        function() -- Line: 169; upvalues: a1 (val), a4 (val)
            a1._momentaryClearThread = nil
            a1.set(a1, a4)
        end
    )
end

function u48:set(a2) -- Line: 176
    local _momentaryClearThread = self._momentaryClearThread

    if _momentaryClearThread then
        task.cancel(_momentaryClearThread)

        self._momentaryClearThread = nil
    end

    if self._value ~= a2 then
        self._value = a2
        self._changeSignal:fire(a2)
    end
end

function u48.signal(a1) -- Line: 189
    return a1._changeSignal
end

function u48:connect(a2, a3) -- Line: 193
    local v1 = self._changeSignal:connect(a2)

    if a3 == true then
        a2(self._value)
    end

    return v1
end

local u55 = {}
u55.__index = u55

function u55.new(a1, a2, a3) -- Line: 219; upvalues: u55 (val); types: a3: function?
    if not a1 then
        error("No signal provided to MappedSignal")
    end

    if not a2 then
        error("No fetchMapFunction provided to MappedSignal")
    end

    return (setmetatable(
        {_signal = a1, _fetchMapFunction = a2, _eventReceiver = a3},
        u55
    ))
end

function u55:connect(a2) -- Line: 233
    if not self._signal then
        warn("MappedSignal: Missing signal")
        return function() -- Line: 236
        end
    end

    local v1 = self._signal:connect(function() -- Line: 239; upvalues: self (val), a2 (val)
        if self._eventReceiver then
            self._eventReceiver()
        end

        a2(self._fetchMapFunction())
    end)

    if self._eventReceiver then
        self._eventReceiver()
    end

    a2(self._fetchMapFunction())

    return v1
end

function u55.get(a1) -- Line: 253
    return a1._fetchMapFunction()
end

function setCoreGuiAvailability(a1, a2, a3)
    -- Line: 257
    -- upvalues: StarterGui (val)
    -- types: a1: table, a3: function?
    local v1 = StarterGui.CoreGuiChangedSignal:Connect(function()
        -- Line: 262
        -- upvalues: StarterGui (upval), a2 (val), a3 (val), a1 (val)
        local CoreGuiEnabled = StarterGui:GetCoreGuiEnabled(a2)

        if a3 then
            a3(CoreGuiEnabled)
            return
        end

        if CoreGuiEnabled then
            a1.availability:available()
            return
        end

        a1.availability:unavailable()
    end)
    local CoreGuiEnabled = StarterGui:GetCoreGuiEnabled(a2)

    if a3 then
        a3(CoreGuiEnabled)
        return v1
    end

    if CoreGuiEnabled then
        a1.availability:available()
        return v1
    end

    a1.availability:unavailable()

    return v1
end

return {
    MappedSignal = u55,
    AvailabilitySignal = u28,
    AvailabilitySignalState = u27,
    NotifySignal = u39,
    ObservableValue = u48,
    setCoreGuiAvailability = setCoreGuiAvailability,
}