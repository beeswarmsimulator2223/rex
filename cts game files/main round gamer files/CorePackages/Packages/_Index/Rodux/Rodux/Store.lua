-- Script path: game:GetService("CorePackages").Packages._Index.Rodux.Rodux.Store
-- Decompile time: 7.54 ms

local result, v1
local RunService = game:GetService("RunService")
local Signal = require(script.Parent.Signal)
local NoYield = require(script.Parent.NoYield)
_, result = xpcall(
    function() -- Line: 6
        return game:DefineFastFlag("RoduxWeakFlushConnection", false)
    end,
    function() -- Line: 8
        return true
    end
)
local u20 = {}

function u20.reportReducerError(a1, a2, a3) -- Line: 15
    error(string.format("Received error: %s\n\n%s", a3.message, a3.thrownValue))
end

function u20.reportUpdateError(a1, a2, a3, a4) -- Line: 18
    error(string.format("Received error: %s\n\n%s", a4.message, a4.thrownValue))
end

local function tracebackReporter(a1) -- Line: 23
    return debug.traceback((tostring(a1)))
end

local u24 = {}
local u25 = {}
u24._flushEvent = RunService.Heartbeat
u24._weakFlushConnection = result
u24.__index = u24

function u24.new(a1, a2, a3, a4, a5)
    -- Line: 55
    -- upvalues: u20 (val), Signal (val), tracebackReporter (val), u24 (val)
    local v1, v2, v3
    assert(typeof(a1) == "function", "Bad argument #1 to Store.new, expected function.")

    local v4 = true

    if a3 ~= nil then
        v4 = typeof(a3) == "table"
    end

    assert(v4, "Bad argument #3 to Store.new, expected nil or table.")

    v4 = true

    if a5 ~= nil then
        v4 = false

        if typeof(a5) == "table" then
            v4 = a5.__className == "Devtools"
        end
    end

    assert(v4, "Bad argument #5 to Store.new, expected nil or Devtools object.")

    if a3 == nil then
        v3 = a4
    else
        local v5 = #a3
        v2 = a3

        for i = 1, v5 do
            v1 = ("Expected the middleware ('%s') at index %d to be a function."):format(tostring(v2[i]), i)
            assert(typeof(v2[i]) == "function", v1)
        end
    end

    local u72 = {}
    u72._source = string.match(debug.traceback(), "^.-\n(.-)\n")
    u72._errorReporter = v3 or u20
    u72._isDispatching = false
    u72._lastState = nil
    u72.changed = Signal.new(u72)
    u72._reducer = v6

    function u72._flushHandler(a1) -- Line: 80; upvalues: u72 (val)
        u72.changed:fire(a1, u72._lastState)
    end

    if v7 then
        u72._devtools = v7
        v7:_hookIntoStore(u72)
    end

    local u111 = {type = "@@INIT"}
    u72._actionLog = {u111}
    local success, result = xpcall(
        function() -- Line: 96; upvalues: u72 (val), a2 (val), u111 (val)
            u72._state = u72._reducer(a2, u111)
        end,
        tracebackReporter
    )

    if not success then
        u72._errorReporter.reportReducerError(
            a2,
            u111,
            {message = "Caught error in reducer with init", thrownValue = result}
        )

        u72._state = a2
    end

    u72._lastState = u72._state
    u72._mutatedSinceFlush = false
    u72._connections = {}

    setmetatable(u72, u24)

    if not u24._weakFlushConnection then
        table.insert(
            u72._connections,
            (u72._flushEvent:Connect(function() -- Line: 126; upvalues: u72 (val)
                u72:flush()
            end))
        )
    else
        v1 = {store = u72}
        local u147 = setmetatable(
            v1,
            {__mode = "v"}
        )
        local u148 = nil
        u148 = (u72._flushEvent:Connect(function() -- Line: 116; upvalues: u147 (val), u148 (ref)
            local store = u147.store

            if store == nil then
                u148:Disconnect()
                return
            end

            store:flush()
        end))

        table.insert(u72._connections, u148)
    end

    if v2 then
        local dispatch = u72.dispatch

        local function u190(...) -- Line: 134; upvalues: dispatch (val), u72 (val)
            return dispatch(u72, ...)
        end

        for j = #v2, 1, -1 do
            u190 = v2[j](u190, u72)
        end

        function u72.dispatch(a1, ...) -- Line: 143; upvalues: u190 (ref)
            return u190(...)
        end
    end

    return u72
end

function u24.getState(a1) -- Line: 154
    if a1._isDispatching then
        error(("You may not call store:getState() while the reducer is executing. The reducer (%s) has already received the state as an argument. Pass it down from the top reducer instead of reading it from the store."):format((tostring(a1._reducer))))
    end

    return a1._state
end

function u24.dispatch(a1, a2) -- Line: 171; upvalues: u24 (val), u25 (val)
    if typeof(a2) ~= "table" then
        error(("Actions must be tables. Use custom middleware for %q actions."):format((typeof(a2))), 2)
    end

    if a2.type == nil then
        error("Actions may not have an undefined 'type' property. " .. "Have you misspelled a constant? \n" .. tostring(a2), 2)
    end

    if a1._isDispatching then
        error("Reducers may not dispatch actions.")
    end

    local success, err = pcall(function() -- Line: 189; upvalues: a1 (val), a2 (val), u24 (upval), u25 (upval)
        a1._isDispatching = true
        a1._state = a1._reducer(a1._state, a2)
        a1._mutatedSinceFlush = true

        if u24._weakFlushConnection and a1._connections ~= nil then
            u25[a1] = true
        end
    end)
    a1._isDispatching = false

    if not success then
        a1._errorReporter.reportReducerError(
            a1._state,
            a2,
            {message = "Caught error in reducer", thrownValue = err}
        )
    end

    if #a1._actionLog == 3 then
        table.remove(a1._actionLog, 1)
    end

    table.insert(a1._actionLog, a2)
end

function u24.destruct(a1) -- Line: 221; upvalues: u25 (val)
    for i, v in ipairs(a1._connections) do
        v:Disconnect()
    end

    a1._connections = nil
    u25[a1] = nil
end

function u24:flush() -- Line: 233; upvalues: u25 (val), NoYield (val), tracebackReporter (val)
    if not self._mutatedSinceFlush then
        return
    end

    self._mutatedSinceFlush = false
    u25[self] = nil
    local _state = self._state
    local success, result = xpcall(
        function() -- Line: 246; upvalues: NoYield (upval), self (val), _state (val)
            NoYield(self._flushHandler, _state)
        end,
        tracebackReporter
    )

    if not success then
        self._errorReporter.reportUpdateError(
            self._lastState,
            _state,
            self._actionLog,
            {message = "Caught error flushing store updates", thrownValue = result}
        )
    end

    self._lastState = _state
end

return u24