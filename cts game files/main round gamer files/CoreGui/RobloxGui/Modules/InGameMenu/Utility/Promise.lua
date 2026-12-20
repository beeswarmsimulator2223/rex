-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Utility.Promise
-- Decompile time: 10.63 ms

local function pack(...) -- Line: 13
    return (select("#", ...)), {...}
end

local function wpcallPacked(a1, ...) -- Line: 26; upvalues: pack (val)
    local u3, u4 = pack(...)
    local traceback = debug.traceback
    local v1, v2 = pack(
        xpcall(
            function() -- Line: 29; upvalues: a1 (val), u4 (val), u3 (val)
                return a1(unpack(u4, 1, u3))
            end,
            traceback
        )
    )

    return v1, v2
end

local function createAdvancer(a1, a2, a3) -- Line: 49; upvalues: wpcallPacked (val)
    return function(...) -- Line: 50; upvalues: wpcallPacked (upval), a1 (val), a2 (val), a3 (val)
        local v1, v2 = wpcallPacked(a1, ...)

        if v2[1] then
            a2(unpack(v2, 2, v1))
            return
        end

        a3(unpack(v2, 2, v1))
    end
end

local function isEmpty(a1) -- Line: 62
    return next(a1) == nil
end

local function createSymbol(a1) -- Line: 66
    assert(type(a1) == "string", "createSymbol requires `name` to be a string.")

    local v1 = newproxy(true)
    local v2 = getmetatable(v1)

    function v2.__tostring() -- Line: 71; upvalues: a1 (val)
        return ("Symbol(%s)"):format(a1)
    end

    return v1
end

assert(true, "createSymbol requires `name` to be a string.")

local u11 = newproxy(true)
local v1 = getmetatable(u11)
local u15 = "PromiseMarker"

function v1.__tostring() -- Line: 71; upvalues: u15 (val)
    return ("Symbol(%s)"):format(u15)
end

local u17 = {prototype = {}}
u17.__index = u17.prototype
local v2 = {}

assert(true, "createSymbol requires `name` to be a string.")

local v3 = newproxy(true)
local v4 = getmetatable(v3)
local u31 = "Started"

function v4.__tostring() -- Line: 71; upvalues: u31 (val)
    return ("Symbol(%s)"):format(u31)
end

v2.Started = v3

assert(true, "createSymbol requires `name` to be a string.")

v3 = newproxy(true)
v4 = getmetatable(v3)
local u43 = "Resolved"

function v4.__tostring() -- Line: 71; upvalues: u43 (val)
    return ("Symbol(%s)"):format(u43)
end

v2.Resolved = v3

assert(true, "createSymbol requires `name` to be a string.")

v3 = newproxy(true)
v4 = getmetatable(v3)
local u55 = "Rejected"

function v4.__tostring() -- Line: 71; upvalues: u55 (val)
    return ("Symbol(%s)"):format(u55)
end

v2.Rejected = v3
u17.Status = v2

function u17.new(a1) -- Line: 114; upvalues: u11 (val), u17 (val), wpcallPacked (val)
    local v1
    local u1 = {}
    u1._source = debug.traceback()
    u1[u11] = true
    u1._status = u17.Status.Started
    u1._values = nil
    u1._valuesLength = -1
    u1._unhandledRejection = false
    u1._queuedResolve = {}
    u1._queuedReject = {}

    setmetatable(u1, u17)

    local function reject(...) -- Line: 146; upvalues: u1 (val)
        u1:_reject(...)
    end

    _, v1 = wpcallPacked(
        a1,
        function(...) -- Line: 142; upvalues: u1 (val)
            u1:_resolve(...)
        end,
        reject
    )
    local v2 = v1[1]
    local v3 = v1[2]

    if not v2 and u1._status == u17.Status.Started then
        reject(v3)
    end

    return u1
end

function u17.resolve(a1) -- Line: 164; upvalues: u17 (val)
    return u17.new(function(a1_2) -- Line: 165; upvalues: a1 (val)
        a1_2(a1)
    end)
end

function u17.reject(a1) -- Line: 173; upvalues: u17 (val)
    return u17.new(function(a1_2, a2) -- Line: 174; upvalues: a1 (val)
        a2(a1)
    end)
end

function u17.all(a1) -- Line: 184; upvalues: u17 (val)
    if type(a1) ~= "table" then
        error("Please pass a list of promises to Promise.all", 2)
    end

    if #a1 == 0 then
        return u17.resolve({})
    end

    local v1 = #a1

    for i = 1, v1 do
        if not u17.is(a1[i]) then
            error(("Non-promise value passed into Promise.all at index #%d"):format(i), 2)
        end
    end

    return u17.new(function(a1_2, a2) -- Line: 202; upvalues: a1 (val)
        local u2 = {}
        local u3 = 0

        local function resolveOne(a1_3, ...) -- Line: 211; upvalues: u2 (val), u3 (ref), a1 (upval), a1_2 (val)
            u2[a1_3] = (...)
            u3 = u3 + 1

            if u3 == #a1 then
                a1_2(u2)
            end
        end

        local v1 = #a1

        for i = 1, v1 do
            a1[i]:andThen(
                function(...) -- Line: 224; upvalues: resolveOne (val), i (val)
                    resolveOne(i, ...)
                end,
                function(...) -- Line: 227; upvalues: a2 (val)
                    a2(...)
                end
            )
        end
    end)
end

function u17.is(a1) -- Line: 238; upvalues: u11 (val)
    if type(a1) ~= "table" then
        return false
    end

    return a1[u11] == true
end

function u17.prototype.getStatus(a1) -- Line: 246
    return a1._status
end

function u17.prototype:andThen(a2, a3) -- Line: 255; upvalues: u17 (val), wpcallPacked (val)
    self._unhandledRejection = false
    return u17.new(function(a1, a2_2)
        -- Line: 259
        -- upvalues: a2 (val), wpcallPacked (upval), a3 (val), self (val), u17 (upval)
        local v1 = a1

        if a2 then
            local u4 = a2

            function v1(...) -- Line: 50; upvalues: wpcallPacked (upval), u4 (val), a1 (val), a2_2 (val)
                local v1, v2 = wpcallPacked(u4, ...)

                if v2[1] then
                    a1(unpack(v2, 2, v1))
                    return
                end

                a2_2(unpack(v2, 2, v1))
            end
        end

        local v2 = a2_2

        if a3 then
            local u9 = a3

            function v2(...) -- Line: 50; upvalues: wpcallPacked (upval), u9 (val), a1 (val), a2_2 (val)
                local v1, v2 = wpcallPacked(u9, ...)

                if v2[1] then
                    a1(unpack(v2, 2, v1))
                    return
                end

                a2_2(unpack(v2, 2, v1))
            end
        end

        if self._status == u17.Status.Started then
            table.insert(self._queuedResolve, v1)
            table.insert(self._queuedReject, v2)

            return
        end

        if self._status == u17.Status.Resolved then
            local _values = self._values
            local _valuesLength = self._valuesLength

            v1(unpack(_values, 1, _valuesLength))

            return
        end

        if self._status == u17.Status.Rejected then
            local _values_2 = self._values
            local _valuesLength_2 = self._valuesLength

            v2(unpack(_values_2, 1, _valuesLength_2))
        end
    end)
end

function u17.prototype.catch(a1, a2) -- Line: 290
    return a1:andThen(nil, a2)
end

function u17.prototype.await(a1) -- Line: 299; upvalues: u17 (val), pack (val)
    a1._unhandledRejection = false

    if a1._status == u17.Status.Started then
        local u6 = nil
        local u7 = nil
        local BindableEvent = Instance.new("BindableEvent")

        a1:andThen(
            function(...) -- Line: 308; upvalues: u7 (ref), u6 (ref), pack (upval), BindableEvent (val)
                local v1, v2 = pack(...)
                u7 = v1
                u6 = v2

                BindableEvent:Fire(true)
            end,
            function(...) -- Line: 312; upvalues: u7 (ref), u6 (ref), pack (upval), BindableEvent (val)
                local v1, v2 = pack(...)
                u7 = v1
                u6 = v2

                BindableEvent:Fire(false)
            end
        )

        local v1 = BindableEvent.Event:Wait()
        BindableEvent:Destroy()

        local v2 = u7

        return v1, (unpack(u6, 1, v2))
    end

    if a1._status == u17.Status.Resolved then
        local _values = a1._values
        local _valuesLength = a1._valuesLength

        return true, unpack(_values, 1, _valuesLength)
    end

    if a1._status ~= u17.Status.Rejected then
        error("Promise had an invalid status.")
        return
    end

    local _values_2 = a1._values
    local _valuesLength_2 = a1._valuesLength

    return false, unpack(_values_2, 1, _valuesLength_2)
end

function u17.prototype._unwrap(a1) -- Line: 338; upvalues: u17 (val)
    if a1._status == u17.Status.Started then
        error("Promise has not resolved or rejected.", 2)
    end

    local v1 = a1._status == u17.Status.Resolved
    local _values = a1._values
    local _valuesLength = a1._valuesLength

    return v1, unpack(_values, 1, _valuesLength)
end

function u17.prototype:_resolve(...) -- Line: 348; upvalues: u17 (val), pack (val)
    local v1, v2

    if self._status ~= u17.Status.Started then
        return
    end

    if u17.is((...)) then
        v1 = select("#", ...)

        if v1 > 1 then
            v1 = ("When returning a Promise from andThen, extra arguments are discarded! See:\n\n%s"):format(self._source)
            warn(v1)
        end

        ;(...):andThen(
            function(...) -- Line: 367; upvalues: self (val)
                self:_resolve(...)
            end,
            function(...) -- Line: 370; upvalues: self (val)
                self:_reject(...)
            end
        )

        return
    end

    self._status = u17.Status.Resolved
    v1, v2 = pack(...)
    self._valuesLength = v1
    self._values = v2

    for i, v in ipairs(self._queuedResolve) do
        v(...)
    end
end

function u17.prototype:_reject(...) -- Line: 387; upvalues: u17 (val), pack (val)
    if self._status ~= u17.Status.Started then
        return
    end

    self._status = u17.Status.Rejected
    local v1, v2 = pack(...)
    self._valuesLength = v1
    self._values = v2

    if not (next(self._queuedReject) == nil) then
        for i, v in ipairs(self._queuedReject) do
            v(...)
        end

        return
    end

    self._unhandledRejection = true
    local u38 = tostring((...))

    spawn(function() -- Line: 410; upvalues: self (val), u38 (val)
        if not self._unhandledRejection then
            return
        end

        local v1 = ("Unhandled promise rejection:\n\n%s\n\n%s"):format(u38, self._source)
        warn(v1)
    end)
end

return u17