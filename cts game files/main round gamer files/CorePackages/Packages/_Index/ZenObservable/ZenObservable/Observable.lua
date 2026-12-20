-- Script path: game:GetService("CorePackages").Packages._Index.ZenObservable.ZenObservable.Observable
-- Decompile time: 29.10 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Promise = require(Parent.Promise)
local instanceof = LuauPolyfill.instanceof
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local setTimeout = LuauPolyfill.setTimeout
local Array = LuauPolyfill.Array
local Symbol = LuauPolyfill.Symbol
local u15 = nil
local u16 = nil
local notifySubscription = nil

local function isCallable(a1) -- Line: 29
    if typeof(a1) == "function" then
        return true
    end

    if typeof(a1) == "table" then
        local v1 = getmetatable(a1)

        if v1 and rawget(v1, "__call") then
            return true
        end

        if a1._isMockFunction then
            return true
        end
    end

    return false
end

local function hasSymbols() -- Line: 45; upvalues: Symbol (val)
    local v1 = false

    if typeof(Symbol) == "table" then
        v1 = typeof((getmetatable(Symbol)).__call) == "function"
    end

    return v1
end

local function hasSymbol(a1) -- Line: 50; upvalues: Symbol (val), Boolean (val); types: a1: string
    local v1 = false

    if typeof(Symbol) == "table" then
        v1 = typeof((getmetatable(Symbol)).__call) == "function"
    end

    if v1 then
        v1 = Boolean.toJSBoolean(Symbol[a1])
    end

    return v1
end

local function getSymbol(a1) -- Line: 54; upvalues: Symbol (val), Boolean (val); types: a1: string
    local v1 = false

    if typeof(Symbol) == "table" then
        v1 = typeof((getmetatable(Symbol)).__call) == "function"
    end

    if v1 then
        v1 = Boolean.toJSBoolean(Symbol[a1])
    end

    if v1 then
        return Symbol[a1]
    end

    return "@@" .. a1
end

local v1 = false

if typeof(Symbol) == "table" then
    v1 = typeof((getmetatable(Symbol)).__call) == "function"
end

if v1 then
    v1 = false

    if typeof(Symbol) == "table" then
        v1 = typeof((getmetatable(Symbol)).__call) == "function"
    end

    if v1 then
        v1 = Boolean.toJSBoolean(Symbol.observable)
    end

    if not v1 then
        Symbol.observable = Symbol("observable")
    end
end

local v2 = false

if typeof(Symbol) == "table" then
    v2 = typeof((getmetatable(Symbol)).__call) == "function"
end

if v2 then
    v2 = Boolean.toJSBoolean(Symbol.iterator)
end

if v2 then
    local iterator = Symbol.iterator
end

local v3 = false

if typeof(Symbol) == "table" then
    v3 = typeof((getmetatable(Symbol)).__call) == "function"
end

if v3 then
    v3 = Boolean.toJSBoolean(Symbol.observable)
end

local observable = if not v3 then "@@observable" else Symbol.observable
local v4 = false

if typeof(Symbol) == "table" then
    v4 = typeof((getmetatable(Symbol)).__call) == "function"
end

if v4 then
    v4 = Boolean.toJSBoolean(Symbol.species)
end

local species = if not v4 then "@@species" else Symbol.species

local function getMethod(a1, a2) -- Line: 72; upvalues: Error (val)
    local v1
    local v2 = a1[a2]

    if v2 == nil then
        return nil
    end

    if typeof(v2) == "function" then
        v1 = true
    elseif typeof(v2) ~= "table" then
        v1 = false
    else
        local v3 = getmetatable(v2)
        v1 = if not v3 then
            not not v2._isMockFunction
        else
            if not rawget(v3, "__call") then not not v2._isMockFunction else true
    end

    if not v1 then
        error(Error.new((tostring(v2)) .. " is not a function"))
    end

    return v2
end

local function getSpecies(a1) -- Line: 86; upvalues: species (val), u15 (ref)
    local v1 = a1[species]

    if v1 ~= nil then
        return v1
    end

    return u15
end

local function isObservable(a1) -- Line: 97; upvalues: instanceof (val), u15 (ref)
    return instanceof(a1, u15)
end

local u179 = nil
local v5 = {
    __call = function(a1, a2) -- Line: 104; upvalues: u179 (ref), setTimeout (val)
        if u179.log then
            u179:log(a2)
            return
        end

        setTimeout(
            function() -- Line: 108; upvalues: a2 (val)
                error(a2)
            end,
            0
        )
    end,
}
u179 = setmetatable(
    {},
    v5
)

local function enqueue(a1) -- Line: 116; upvalues: Promise (val), u179 (ref)
    (Promise.delay(0)):doneCall(function() -- Line: 117; upvalues: a1 (val), u179 (upval)
        xpcall(
            a1,
            function(a1) -- Line: 118; upvalues: u179 (upval)
                u179(a1)
            end
        )
    end)
end

local function cleanupSubscription(a1) -- Line: 124; upvalues: Error (val), u179 (ref); types: a1: table
    local v1
    local _cleanup = a1._cleanup

    if _cleanup == nil then
        return
    end

    a1._cleanup = nil

    if not _cleanup then
        return
    end

    local v2 = true
    local v3 = nil

    if typeof(_cleanup) == "function" then
        v1 = true
    elseif typeof(_cleanup) ~= "table" then
        v1 = false
    else
        local v4 = getmetatable(_cleanup)
        v1 = if not v4 then
            not not _cleanup._isMockFunction
        else
            if not rawget(v4, "__call") then not not _cleanup._isMockFunction else true
    end

    if not v1 then
        local unsubscribe = _cleanup.unsubscribe

        if unsubscribe ~= nil then
            local v5

            if typeof(unsubscribe) == "function" then
                v5 = true
            elseif typeof(unsubscribe) ~= "table" then
                v5 = false
            else
                local v6 = getmetatable(unsubscribe)
                v5 = if not v6 then
                    not not unsubscribe._isMockFunction
                else
                    if not rawget(v6, "__call") then not not unsubscribe._isMockFunction else true
            end

            if not v5 then
                error(Error.new((tostring(unsubscribe)) .. " is not a function"))
            end

            v1 = unsubscribe
        else
            v1 = nil
        end

        if v1 then
            local success_2, err_2 = pcall(v1, _cleanup)
            v2 = success_2
            v3 = err_2
        end
    else
        local success, err = pcall(_cleanup)
        v2 = success
        v3 = err
    end

    if not v2 then
        u179(v3)
    end
end

local function closeSubscription(a1) -- Line: 153; types: a1: table
    a1._observer = nil
    a1._queue = nil
    a1._state = "closed"
end

local function flushSubscription(a1)
    -- Line: 159
    -- upvalues: Boolean (val), notifySubscription (ref)
    -- types: a1: table
    local _queue = a1._queue

    if not Boolean.toJSBoolean(_queue) then
        return
    end

    a1._queue = nil
    a1._state = "ready"
    local v1 = #_queue

    for i = 1, v1 do
        notifySubscription(a1, _queue[i].type, _queue[i].value)

        if a1._state == "closed" then
            break
        end
    end
end

function notifySubscription(a1, a2, a3)
    -- Line: 177
    -- upvalues: getMethod (val), u179 (ref), cleanupSubscription (val)
    -- types: a1: table
    a1._state = "running"
    local _observer = a1._observer
    local v1 = nil
    local success, err = pcall(getMethod, _observer, a2)

    if not success then
        u179(err)
        return
    end

    if a2 ~= "next" then
        if a2 == "error" then
            a1._observer = nil
            a1._queue = nil
            a1._state = "closed"

            if not err then
                u179(a3)
            else
                local success_3, err_3 = pcall(err, _observer, a3)
                success = success_3
                v1 = err_3
            end
        elseif a2 == "complete" then
            a1._observer = nil
            a1._queue = nil
            a1._state = "closed"

            if err then
                local success_4, err_4 = pcall(err, _observer, a3)
                success = success_4
                v1 = err_4
            end
        end
    elseif err then
        local success_2, err_2 = pcall(err, _observer, a3)
        success = success_2
        v1 = err_2
    end

    if not success then
        u179(v1)
    end

    if a1._state == "closed" then
        cleanupSubscription(a1)
        return
    end

    if a1._state == "running" then
        a1._state = "ready"
    end
end

local function onNotify(a1, a2, a3)
    -- Line: 216
    -- upvalues: flushSubscription (val), Promise (val), u179 (ref), notifySubscription (ref)
    -- types: a1: table
    if a1._state == "closed" then
        return
    end

    if a1._state == "buffering" then
        assert(a1._queue, "observable subscription queue nil during onNotify")

        table.insert(
            a1._queue,
            {type = a2, value = a3}
        )

        return
    end

    if a1._state == "ready" then
        notifySubscription(a1, a2, a3)
        return
    end

    a1._state = "buffering"
    a1._queue = {{type = a2, value = a3}}

    local function u17() -- Line: 230; upvalues: flushSubscription (upval), a1 (val)
        return flushSubscription(a1)
    end

    ;(Promise.delay(0)):doneCall(function() -- Line: 117; upvalues: u17 (val), u179 (upval)
        xpcall(
            u17,
            function(a1) -- Line: 118; upvalues: u179 (upval)
                u179(a1)
            end
        )
    end)
end

local u233 = {}

function u233.__index(a1, a2) -- Line: 259; upvalues: u233 (val)
    if a2 == "closed" then
        return a1._state == "closed"
    end

    if rawget(a1, a2) then
        return (rawget(a1, a2))
    end

    if rawget(u233, a2) then
        return (rawget(u233, a2))
    end

    return nil
end

function u233.__newindex(a1, a2, a3) -- Line: 271
    if a2 == "closed" then
        error("setting getter-only property 'closed'")
    end

    rawset(a1, a2, a3)
end

function u233.new(a1, a2) -- Line: 278; upvalues: u233 (val), u16 (ref); types: a1: table, a2: function
    local v1 = setmetatable(
        {},
        u233
    )
    v1._cleanup = nil
    v1._observer = a1
    v1._queue = nil
    v1._state = "initializing"
    local v2 = u16.new(v1)
    local success, err = pcall(a2, v2)

    if not success then
        v2:error(err)
    else
        v1._cleanup = err
    end

    if v1._state == "initializing" then
        v1._state = "ready"
    end

    return v1
end

function u233:unsubscribe() -- Line: 304; upvalues: cleanupSubscription (val)
    if self._state ~= "closed" then
        self._observer = nil
        self._queue = nil
        self._state = "closed"

        cleanupSubscription(self)
    end
end

u16 = {}

function u16.__index(a1, a2) -- Line: 320; upvalues: u16 (ref)
    if a2 == "closed" then
        return a1._subscription._state == "closed"
    end

    local v1 = u16

    if rawget(v1, a2) then
        return (rawget(u16, a2))
    end

    return (rawget(a1, a2))
end

function u16.__newindex(a1, a2, a3) -- Line: 329
    if a2 == "closed" then
        error("setting getter-only property 'closed'")
    end

    rawset(a1, a2, a3)
end

function u16.new(a1) -- Line: 336; upvalues: u16 (ref); types: a1: table
    return (setmetatable(
        {_subscription = a1},
        u16
    ))
end

function u16:next(a2) -- Line: 345; upvalues: onNotify (val)
    onNotify(self._subscription, "next", a2)
end

function u16:error(a2) -- Line: 349; upvalues: onNotify (val)
    onNotify(self._subscription, "error", a2)
end

function u16:complete() -- Line: 353; upvalues: onNotify (val)
    onNotify(self._subscription, "complete")
end

u15 = {}
u15.__index = u15

local function isObservableClass(a1) -- Line: 413; upvalues: observable (val), u15 (ref)
    local v1 = false

    if typeof(a1) == "table" then
        v1 = false

        if a1[observable] == u15[observable] then
            v1 = typeof((rawget(a1, "new"))) == "function"
        end
    end

    return v1
end

function u15.new(a1) -- Line: 419; upvalues: u15 (ref); types: a1: function
    local v1

    if typeof(a1) == "function" then
        v1 = true
    elseif typeof(a1) ~= "table" then
        v1 = false
    else
        local v2 = getmetatable(a1)
        v1 = if not v2 then
            not not a1._isMockFunction
        else
            if not rawget(v2, "__call") then not not a1._isMockFunction else true
    end

    if not v1 then
        error("Observable initializer must be a function")
    end

    return (setmetatable(
        {_subscriber = a1},
        u15
    ))
end

function u15:subscribe(a2, a3, a4)
    -- Line: 437
    -- upvalues: u233 (val)
    -- types: self: table, a3: function?, a4: function?
    if typeof(a2) ~= "table" or a2 == nil then
        a2 = {next = a2, error = a3, complete = a4}
    end

    return (u233.new(a2, self._subscriber))
end

function u15.forEach(a1, a2) -- Line: 455; upvalues: Promise (val), Error (val); types: a1: table, a2: function
    return Promise.new(function(a1_2, a2_2) -- Line: 456; upvalues: a2 (val), Error (upval), a1 (val)
        local v1
        local v2 = a2

        if typeof(v2) == "function" then
            v1 = true
        elseif typeof(v2) ~= "table" then
            v1 = false
        else
            local v3 = getmetatable(v2)
            v1 = if not v3 then
                not not v2._isMockFunction
            else
                if not rawget(v3, "__call") then not not v2._isMockFunction else true
        end

        if not v1 then
            a2_2(Error.new((tostring(a2)) .. " is not a function"))
            return
        end

        local u36 = nil

        local function done() -- Line: 466; upvalues: u36 (ref), a1_2 (val)
            u36:unsubscribe()
            a1_2()
        end

        u36 = (a1:subscribe({
            next = function(a1, a2_3) -- Line: 472; upvalues: a2 (upval), done (val), a2_2 (val), u36 (ref)
                local success, err = pcall(a2, a2_3, done)

                if not success then
                    a2_2(err)
                    u36:unsubscribe()
                end
            end,
            error = function(a1, a2) -- Line: 481; upvalues: a2_2 (val)
                a2_2(a2)
            end,
            complete = function(a1) -- Line: 484; upvalues: a1_2 (val)
                a1_2()
            end,
        }))
    end)
end

function u15.map(a1, a2)
    -- Line: 492
    -- upvalues: Error (val), species (val), u15 (ref)
    -- types: a1: table, a2: function
    local v1, v2

    if typeof(a2) == "function" then
        v1 = true
    elseif typeof(a2) ~= "table" then
        v1 = false
    else
        v2 = getmetatable(a2)
        v1 = if not v2 then
            not not a2._isMockFunction
        else
            if not rawget(v2, "__call") then not not a2._isMockFunction else true
    end

    if not v1 then
        error(Error.new((tostring(a2)) .. " is not a function"))
    end

    v2 = a1[species]

    return (if v2 == nil then u15 else v2).new(function(a1_2) -- Line: 501; upvalues: a1 (val), a2 (val)
        return a1:subscribe({
            next = function(a1, a2_2) -- Line: 503; upvalues: a2 (upval), a1_2 (val)
                local success, err = pcall(a2, a2_2)

                if not success then
                    a1_2:error(err)
                    return
                end

                a1_2:next(err)
            end,
            error = function(a1, a2) -- Line: 514; upvalues: a1_2 (val)
                a1_2:error(a2)
            end,
            complete = function(a1) -- Line: 517; upvalues: a1_2 (val)
                a1_2:complete()
            end,
        })
    end)
end

function u15.filter(a1, a2)
    -- Line: 526
    -- upvalues: Error (val), species (val), u15 (ref), Boolean (val)
    -- types: a1: table, a2: function
    local v1, v2

    if typeof(a2) == "function" then
        v1 = true
    elseif typeof(a2) ~= "table" then
        v1 = false
    else
        v2 = getmetatable(a2)
        v1 = if not v2 then
            not not a2._isMockFunction
        else
            if not rawget(v2, "__call") then not not a2._isMockFunction else true
    end

    if not v1 then
        error(Error.new((tostring(a2)) .. " is not a function"))
    end

    v2 = a1[species]

    return (if v2 == nil then u15 else v2).new(function(a1_2)
        -- Line: 535
        -- upvalues: a1 (val), a2 (val), Boolean (upval)
        -- types: a1_2: table
        return a1:subscribe({
            next = function(a1, a2_2) -- Line: 537; upvalues: a2 (upval), a1_2 (val), Boolean (upval)
                local success, result = xpcall(
                    a2,
                    function(a1) -- Line: 539; upvalues: a1_2 (upval)
                        a1_2:error(a1)
                    end,
                    a2_2
                )

                if success and not Boolean.toJSBoolean(result) then
                    return
                end

                if not success then
                    return
                end

                a1_2:next(a2_2)
            end,
            error = function(a1, a2) -- Line: 552; upvalues: a1_2 (val)
                a1_2:error(a2)
            end,
            complete = function(a1) -- Line: 555; upvalues: a1_2 (val)
                a1_2:complete()
            end,
        })
    end)
end

function u15.reduce(a1, a2, ...)
    -- Line: 562
    -- upvalues: Error (val), species (val), u15 (ref)
    -- types: a1: table, a2: function
    local v1, v2
    local v3 = {a2, ...}

    if typeof(a2) == "function" then
        v1 = true
    elseif typeof(a2) ~= "table" then
        v1 = false
    else
        v2 = getmetatable(a2)
        v1 = if not v2 then
            not not a2._isMockFunction
        else
            if not rawget(v2, "__call") then not not a2._isMockFunction else true
    end

    if not v1 then
        error(Error.new((tostring(a2)) .. " is not a function"))
    end

    v2 = a1[species]
    v1 = if v2 == nil then u15 else v2
    local u53 = #v3 > 1
    local u54 = false
    local u57 = v3[2]

    return (v1.new(function(a1_2)
        -- Line: 577
        -- upvalues: a1 (val), u54 (ref), u53 (val), u57 (ref), a2 (val), Error (upval)
        -- types: a1_2: table
        return a1:subscribe({
            next = function(a1, a2_2) -- Line: 579; upvalues: u54 (upval), u53 (upval), u57 (upval), a2 (upval), a1_2 (val)
                local v1 = not u54
                u54 = true

                if v1 and not u53 then
                    u57 = a2_2
                    return
                end

                local v2 = u57
                local success, result = xpcall(
                    a2,
                    function(a1) -- Line: 585; upvalues: a1_2 (upval)
                        a1_2:error(a1)
                    end,
                    v2,
                    a2_2
                )
                u57 = result
            end,
            error = function(a1, a2) -- Line: 593; upvalues: a1_2 (val)
                a1_2:error(a2)
            end,
            complete = function(a1) -- Line: 596; upvalues: u54 (upval), u53 (upval), a1_2 (val), Error (upval), u57 (upval)
                if not u54 and not u53 then
                    a1_2:error((Error.new("Cannot reduce an empty sequence")))
                end

                a1_2:next(u57)
                a1_2:complete()
            end,
        })
    end))
end

function u15.concat(a1, ...) -- Line: 609; upvalues: species (val), u15 (ref), Boolean (val)
    local u1 = {}
    u1[1] = ...
    local v1 = a1[species]
    local u6 = if v1 == nil then u15 else v1

    return u6.new(function(a1_2) -- Line: 614; upvalues: u1 (val), u6 (val), a1 (val), Boolean (upval)
        local startNext
        local u1_2 = nil
        local u2 = 1

        function startNext(a1)
            -- Line: 617
            -- upvalues: u1_2 (ref), a1_2 (val), u2 (ref), u1 (upval), startNext (val), u6 (upval)
            u1_2 = a1:subscribe({
                next = function(a1, a2) -- Line: 619; upvalues: a1_2 (upval)
                    a1_2:next(a2)
                end,
                error = function(a1, a2) -- Line: 622; upvalues: a1_2 (upval)
                    a1_2:error(a2)
                end,
                complete = function(a1)
                    -- Line: 625
                    -- upvalues: u2 (upval), u1 (upval), u1_2 (upval), a1_2 (upval), startNext (upval), u6 (upval)
                    if u2 == #u1 + 1 then
                        u1_2 = nil
                        a1_2:complete()

                        return
                    end

                    local v1 = startNext
                    local from = u6.from
                    local v2 = u1
                    local v3 = u2
                    u2 = u2 + 1

                    v1(from(v2[v3]))
                end,
            })
        end

        startNext(a1)

        return function() -- Line: 644; upvalues: Boolean (upval), u1_2 (ref)
            if Boolean.toJSBoolean(u1_2) then
                u1_2:unsubscribe()

                u1_2 = nil
            end
        end
    end)
end

function u15.flatMap(a1, a2)
    -- Line: 654
    -- upvalues: Error (val), species (val), u15 (ref), Boolean (val), Array (val)
    -- types: a1: table, a2: function
    local v1, v2
    local u2 = nil

    if typeof(a2) == "function" then
        v1 = true
    elseif typeof(a2) ~= "table" then
        v1 = false
    else
        v2 = getmetatable(a2)
        v1 = if not v2 then
            not not a2._isMockFunction
        else
            if not rawget(v2, "__call") then not not a2._isMockFunction else true
    end

    if not v1 then
        error(Error.new((tostring(a2)) .. " is not a function"))
    end

    v2 = a1[species]
    local u42 = if v2 == nil then u15 else v2

    return (u42.new(function(a1_2)
        -- Line: 665
        -- upvalues: a1 (val), Boolean (upval), a2 (val), u42 (val), Array (upval), u2 (ref)
        local u1 = {}
        local u9 = a1:subscribe({
            next = function(a1, a2_2)
                -- Line: 668
                -- upvalues: Boolean (upval), a2 (upval), a1_2 (val), u42 (upval), Array (upval), u1 (val), u2 (upval)
                if Boolean.toJSBoolean(a2) then
                    local success, result = xpcall(
                        a2,
                        function(a1) -- Line: 672; upvalues: a1_2 (upval)
                            a1_2:error(a1)
                        end,
                        a2_2
                    )
                    a2_2 = result
                end

                local u15 = nil
                u15 = ((u42.from(a2_2)):subscribe({
                    next = function(a1, a2) -- Line: 680; upvalues: a1_2 (upval)
                        a1_2:next(a2)
                    end,
                    error = function(a1, a2) -- Line: 683; upvalues: a1_2 (upval)
                        a1_2:error(a2)
                    end,
                    complete = function(a1) -- Line: 686; upvalues: Array (upval), u1 (upval), u15 (ref), u2 (upval)
                        local v1 = Array.indexOf(u1, u15)

                        if v1 >= 1 then
                            Array.splice(u1, v1, 1)
                        end

                        u2()
                    end,
                }))

                table.insert(u1, u15)

                return nil
            end,
            error = function(a1, a2) -- Line: 701; upvalues: a1_2 (val)
                a1_2:error(a2)
            end,
            complete = function(a1) -- Line: 704; upvalues: u2 (upval)
                u2()
            end,
        })

        function u2() -- Line: 709; upvalues: u9 (val), u1 (val), a1_2 (val)
            if u9.closed and #u1 == 0 then
                a1_2:complete()
            end
        end

        return function() -- Line: 715; upvalues: Array (upval), u1 (val), u9 (val)
            Array.forEach(
                u1,
                function(a1) -- Line: 716
                    return a1:unsubscribe()
                end
            )

            u9:unsubscribe()
        end
    end))
end

u15[observable] = function(a1) -- Line: 724
    return a1
end

function u15.from(a1, a2)
    -- Line: 729
    -- upvalues: isObservableClass (ref), u15 (ref), Error (val), observable (val), instanceof (val), Array (val)
    -- upvalues: Promise (val), u179 (ref)
    local u10, v1, v2

    if not isObservableClass(a1) then
        v1 = u15
        u10 = a1
    else
        v1 = a1
        u10 = a2
    end

    if u10 == nil then
        error(Error.new((tostring(u10)) .. " is not an object"))
    end

    local v3 = u10[observable]

    if v3 ~= nil then
        local v4

        if typeof(v3) == "function" then
            v4 = true
        elseif typeof(v3) ~= "table" then
            v4 = false
        else
            local v5 = getmetatable(v3)
            v4 = if not v5 then
                not not v3._isMockFunction
            else
                if not rawget(v5, "__call") then not not v3._isMockFunction else true
        end

        if not v4 then
            error(Error.new((tostring(v3)) .. " is not a function"))
        end

        v2 = v3
    else
        v2 = nil
    end

    if not v2 then
        if Array.isArray(u10) then
            return (u15.new(function(a1) -- Line: 780; upvalues: u10 (ref), Promise (upval), u179 (upval)
                local function u1() -- Line: 781; upvalues: a1 (val), u10 (upval)
                    if a1.closed then
                        return
                    end

                    for k, v in pairs(u10) do
                        a1:next(v)

                        if a1.closed then
                            return
                        end
                    end

                    a1:complete()
                end

                ;(Promise.delay(0)):doneCall(function() -- Line: 117; upvalues: u1 (val), u179 (upval)
                    xpcall(
                        u1,
                        function(a1) -- Line: 118; upvalues: u179 (upval)
                            u179(a1)
                        end
                    )
                end)
            end))
        end

        error(Error.new((tostring(u10)) .. " is not observable"))

        return
    end

    local u69 = v2(u10)

    if instanceof(u69, u15) and u69.new == v1.new then
        return u69
    end

    return (v1.new(function(a1) -- Line: 758; upvalues: u69 (val)
        return u69:subscribe(a1)
    end))
end

function u15.of(a1, ...) -- Line: 803; upvalues: isObservableClass (ref), u15 (ref), Promise (val), u179 (ref)
    local u14, v1

    if not isObservableClass(a1) then
        v1 = u15
        u14 = {a1, ...}
    else
        v1 = a1
        u14 = {...}
    end

    return (v1.new(function(a1) -- Line: 813; upvalues: u14 (ref), Promise (upval), u179 (upval)
        local function u1() -- Line: 814; upvalues: a1 (val), u14 (upval)
            if a1.closed then
                return
            end

            for i, v in ipairs(u14) do
                a1:next(v)

                if a1.closed then
                    return
                end
            end

            a1:complete()
        end

        ;(Promise.delay(0)):doneCall(function() -- Line: 117; upvalues: u1 (val), u179 (upval)
            xpcall(
                u1,
                function(a1) -- Line: 118; upvalues: u179 (upval)
                    u179(a1)
                end
            )
        end)
    end))
end

local v6 = false

if typeof(Symbol) == "table" then
    v6 = typeof((getmetatable(Symbol)).__call) == "function"
end

if v6 then
    u15[(Symbol("extensions"))] = {symbol = observable, hostReportError = u179}
end

return {Observable = u15}