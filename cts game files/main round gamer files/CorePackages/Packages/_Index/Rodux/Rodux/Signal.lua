-- Script path: game:GetService("CorePackages").Packages._Index.Rodux.Rodux.Signal
-- Decompile time: 3.77 ms

local result
local __DEV__ = _G.__DEV__
_, result = xpcall(
    function() -- Line: 9
        return game:DefineFastFlag("RoduxRemoveConnectTraceback", false)
    end,
    function() -- Line: 11
        return true
    end
)

local function immutableAppend(a1, ...) -- Line: 15
    local v1 = {}
    local v2 = #a1

    for i = 1, v2 do
        v1[i] = a1[i]
    end

    for j = 1, (select("#", ...)) do
        v1[v2 + j] = (select(j, ...))
    end

    return v1
end

local function immutableRemoveValue(a1, a2) -- Line: 30
    local v1 = {}
    local v2 = #a1
    local v3, v4 = a1, a2

    for i = 1, v2 do
        if v3[i] ~= v4 then
            table.insert(v1, v3[i])
        end
    end

    return v1
end

local u9 = {}
u9.__index = u9

function u9.new(a1) -- Line: 46; upvalues: u9 (val)
    local v1 = {_listeners = {}, _store = a1}
    setmetatable(v1, u9)

    return v1
end

function u9.connect(a1, a2)
    -- Line: 57
    -- upvalues: result (val), __DEV__ (val), immutableAppend (val), immutableRemoveValue (val)
    if typeof(a2) ~= "function" then
        error("Expected the listener to be a function.")
    end

    if a1._store and a1._store._isDispatching then
        error("You may not call store.changed:connect() while the reducer is executing. If you would like to be notified after the store has been updated, subscribe from a component and invoke store:getState() in the callback to access the latest state. ")
    end

    local u15 = {disconnected = false, callback = a2}

    if not result or __DEV__ then
        u15.connectTraceback = debug.traceback()
    end

    a1._listeners = immutableAppend(a1._listeners, u15)

    return {
        disconnect = function()
            -- Line: 83
            -- upvalues: u15 (val), a1 (val), result (upval), __DEV__ (upval), immutableRemoveValue (upval)
            if u15.disconnected then
                error(("Listener connected at: \n%s\nwas already disconnected at: \n%s\n"):format(tostring(u15.connectTraceback), (tostring(u15.disconnectTraceback))))
            end

            if a1._store and a1._store._isDispatching then
                error("You may not unsubscribe from a store listener while the reducer is executing.")
            end

            if not result or __DEV__ then
                u15.disconnectTraceback = debug.traceback()
            end

            u15.disconnected = true
            a1._listeners = immutableRemoveValue(a1._listeners, u15)
        end,
    }
end

function u9.fire(a1, ...) -- Line: 109
    for i, v in ipairs(a1._listeners) do
        if not v.disconnected then
            v.callback(...)
        end
    end
end

return u9