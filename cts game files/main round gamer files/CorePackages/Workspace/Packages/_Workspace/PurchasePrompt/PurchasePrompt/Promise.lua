-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Promise
-- Decompile time: 23.33 ms

local function pack(...) -- Line: 12
    return (select("#", ...)), {...}
end

local function wpcallPacked(a1, ...) -- Line: 25; upvalues: pack (val)
    local u3, u4 = pack(...)
    local traceback = debug.traceback
    local v1, v2 = pack(
        xpcall(
            function() -- Line: 28; upvalues: a1 (val), u4 (val), u3 (val)
                return a1(unpack(u4, 1, u3))
            end,
            traceback
        )
    )

    return v1, v2
end

local function createAdvancer(a1, a2, a3) -- Line: 48; upvalues: wpcallPacked (val)
    return function(...) -- Line: 49; upvalues: wpcallPacked (upval), a1 (val), a2 (val), a3 (val)
        local v1, v2 = wpcallPacked(a1, ...)

        if v2[1] then
            a2(unpack(v2, 2, v1))
            return
        end

        a3(unpack(v2, 2, v1))
    end
end

local function isEmpty(a1) -- Line: 61
    return next(a1) == nil
end

local u4 = {}
u4.__index = u4
u4.Status = {Started = "Started", Resolved = "Resolved", Rejected = "Rejected"}

function u4.new(a1) -- Line: 93; upvalues: u4 (val), wpcallPacked (val)
    local v1
    local u1 = {_type = "Promise", _valuesLength = -1, _unhandledRejection = false}
    u1._source = debug.traceback()
    u1._status = u4.Status.Started
    u1._queuedResolve = {}
    u1._queuedReject = {}

    setmetatable(u1, u4)

    local function reject(...) -- Line: 125; upvalues: u1 (val)
        u1:_reject(...)
    end

    _, v1 = wpcallPacked(
        a1,
        function(...) -- Line: 121; upvalues: u1 (val)
            u1:_resolve(...)
        end,
        reject
    )
    local v2 = v1[1]
    local v3 = v1[2]

    if not v2 and u1._status == u4.Status.Started then
        reject(v3)
    end

    return u1
end

function u4.resolve(a1) -- Line: 143; upvalues: u4 (val)
    return u4.new(function(a1_2) -- Line: 144; upvalues: a1 (val)
        a1_2(a1)
    end)
end

function u4.reject(a1) -- Line: 152; upvalues: u4 (val)
    return u4.new(function(a1_2, a2) -- Line: 153; upvalues: a1 (val)
        a2(a1)
    end)
end

function u4.all(...) -- Line: 163; upvalues: u4 (val)
    local u7 = {}
    u7[1] = ...

    if type(u7[1]) == "table" and u7[1]._type ~= "Promise" then
        u7 = u7[1]
    end

    return (u4.new(function(a1, a2) -- Line: 172; upvalues: u7 (ref), u4 (upval)
        local _values, v1
        local u68 = false
        local u3 = {}
        local u64 = 0
        local u74 = 0

        for k in pairs(u7) do
            u74 = u74 + 1
        end

        local function promiseCompleted(a1_2, a2)
            -- Line: 184
            -- upvalues: u68 (ref), u3 (val), u64 (ref), u74 (ref), a1 (val)
            if u68 then
                return
            end

            u3[a1_2] = a2
            u64 = u64 + 1

            if u64 == u74 then
                a1(u3)

                u68 = true
            end
        end

        if u74 == 0 then
            a1(u3)

            u68 = true

            return
        end

        for k2, v in pairs(u7) do
            if v._status == u4.Status.Started then
                (v:andThen(function(a1_2)
                    -- Line: 208
                    -- upvalues: k2 (val), u68 (ref), u3 (val), u64 (ref), u74 (ref), a1 (val)
                    if u68 then
                        return
                    end

                    u3[k2] = a1_2
                    u64 = u64 + 1

                    if u64 == u74 then
                        a1(u3)

                        u68 = true
                    end
                end)):catch(function(a1) -- Line: 211; upvalues: u68 (ref), a2 (val)
                    u68 = true
                    a2(a1)
                end)
            elseif v._status ~= u4.Status.Resolved then
                v:catch(function(a1) -- Line: 224; upvalues: u68 (ref), a2 (val), v (val)
                    u68 = true
                    local _values = v._values

                    a2(unpack(_values))
                end)
            else
                _values = v._values
                v1 = unpack(_values)

                if not u68 then
                    u3[k2] = v1
                    u64 = u64 + 1

                    if u64 == u74 then
                        a1(u3)

                        u68 = true
                    end
                end
            end
        end
    end))
end

function u4.is(a1) -- Line: 236
    if type(a1) ~= "table" then
        return false
    end

    return a1._type == "Promise"
end

function u4.promisify(a1) -- Line: 247; upvalues: u4 (val)
    return function(...) -- Line: 248; upvalues: u4 (upval), a1 (val)
        local u0 = {}
        u0[1] = ...
        local u5 = select("#", ...)

        return u4.new(function(a1_2, a2) -- Line: 252; upvalues: a1 (upval), u0 (val), u5 (val)
            spawn(function() -- Line: 253; upvalues: a1 (upval), u0 (upval), u5 (upval), a1_2 (val), a2 (val)
                local v1 = u5
                local success, err = pcall(a1, (unpack(u0, 1, v1)))

                if success then
                    a1_2(err)
                    return
                end

                a2(err)
            end)
        end)
    end
end

function u4.getStatus(a1) -- Line: 266
    return a1._status
end

function u4:andThen(a2, a3) -- Line: 274; upvalues: u4 (val), wpcallPacked (val)
    self._unhandledRejection = false
    return u4.new(function(a1, a2_2)
        -- Line: 278
        -- upvalues: a2 (val), wpcallPacked (upval), a3 (val), self (val), u4 (upval)
        local v1 = a1

        if a2 then
            local u4_2 = a2

            function v1(...) -- Line: 49; upvalues: wpcallPacked (upval), u4_2 (val), a1 (val), a2_2 (val)
                local v1, v2 = wpcallPacked(u4_2, ...)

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

            function v2(...) -- Line: 49; upvalues: wpcallPacked (upval), u9 (val), a1 (val), a2_2 (val)
                local v1, v2 = wpcallPacked(u9, ...)

                if v2[1] then
                    a1(unpack(v2, 2, v1))
                    return
                end

                a2_2(unpack(v2, 2, v1))
            end
        end

        if self._status == u4.Status.Started then
            table.insert(self._queuedResolve, v1)
            table.insert(self._queuedReject, v2)

            return
        end

        if self._status == u4.Status.Resolved then
            local _values = self._values
            local _valuesLength = self._valuesLength

            v1(unpack(_values, 1, _valuesLength))

            return
        end

        if self._status == u4.Status.Rejected then
            local _values_2 = self._values
            local _valuesLength_2 = self._valuesLength

            v2(unpack(_values_2, 1, _valuesLength_2))
        end
    end)
end

function u4:catch(a2) -- Line: 309
    return self:andThen(nil, a2)
end

function u4.await(a1) -- Line: 317; upvalues: u4 (val)
    a1._unhandledRejection = false

    if a1._status == u4.Status.Started then
        local u6 = nil
        local u7 = nil
        local BindableEvent = Instance.new("BindableEvent")

        a1:andThen(
            function(...) -- Line: 325; upvalues: u6 (ref), u7 (ref), BindableEvent (val)
                u6 = {...}
                u7 = select("#", ...)

                BindableEvent:Fire(true)
            end,
            function(...) -- Line: 329; upvalues: u6 (ref), u7 (ref), BindableEvent (val)
                u6 = {...}
                u7 = select("#", ...)

                BindableEvent:Fire(false)
            end
        )

        local v1 = BindableEvent.Event:Wait()
        BindableEvent:Destroy()

        local v2 = u7

        return v1, (unpack(u6, 1, v2))
    end

    if a1._status == u4.Status.Resolved then
        local _values = a1._values
        local _valuesLength = a1._valuesLength

        return true, unpack(_values, 1, _valuesLength)
    end

    if a1._status ~= u4.Status.Rejected then
        return
    end

    local _values_2 = a1._values
    local _valuesLength_2 = a1._valuesLength

    return false, unpack(_values_2, 1, _valuesLength_2)
end

function u4:_resolve(...) -- Line: 346; upvalues: u4 (val)
    if self._status ~= u4.Status.Started then
        return
    end

    local v1 = select("#", ...)

    if u4.is((...)) then
        if v1 > 1 then
            local v2 = ("When returning a Promise from andThen, extra arguments are discarded! See:\n\n%s"):format(self._source)
            warn(v2)
        end

        ;(...):andThen(
            function(...) -- Line: 363; upvalues: self (val)
                self:_resolve(...)
            end,
            function(...) -- Line: 365; upvalues: self (val)
                self:_reject(...)
            end
        )

        return
    end

    self._status = u4.Status.Resolved
    self._values = {...}
    self._valuesLength = v1

    for i, v in ipairs(self._queuedResolve) do
        v(...)
    end
end

function u4:_reject(...) -- Line: 382; upvalues: u4 (val)
    if self._status ~= u4.Status.Started then
        return
    end

    self._status = u4.Status.Rejected
    self._values = {...}
    self._valuesLength = select("#", ...)

    if not (next(self._queuedReject) == nil) then
        for i, v in ipairs(self._queuedReject) do
            v(...)
        end

        return
    end

    self._unhandledRejection = true
    local u40 = tostring((...))

    spawn(function() -- Line: 406; upvalues: self (val), u40 (val)
        if not self._unhandledRejection then
            return
        end

        local v1 = ("Unhandled promise rejection:\n\n%s\n\n%s"):format(u40, self._source)
        warn(v1)
    end)
end

return u4