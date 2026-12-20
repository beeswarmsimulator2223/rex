-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.observables.Concast
-- Decompile time: 6.28 ms

local v1 = {}
local Parent = script.Parent.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Set = LuauPolyfill.Set
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error
local Promise = require(Parent.Promise)
local u16 = {}
local Observable = require(script.Parent.Observable).Observable
local iterateObserversSafely = require(script.Parent.iteration).iterateObserversSafely
local fixObservableSubclass = (require(script.Parent.subclassing)).fixObservableSubclass

local function isPromiseLike(a1) -- Line: 50; upvalues: Boolean (val)
    return Boolean.toJSBoolean(a1) and typeof(a1.andThen) == "function"
end

local v2 = {__index = Observable}
local u39 = setmetatable(
    {},
    v2
)
u39.__index = u39

function u39.new(a1)
    -- Line: 125
    -- upvalues: Observable (val), u39 (val), Set (val), u16 (val), Promise (val), iterateObserversSafely (val)
    -- upvalues: Boolean (val)
    local u1 = nil
    local v1 = Observable.new(function(a1) -- Line: 129; upvalues: u1 (ref)
        u1:addObserver(a1)
        return function() -- Line: 131; upvalues: u1 (upval), a1 (val)
            return u1:removeObserver(a1)
        end
    end)
    u1 = setmetatable(v1, u39)
    u1.observers = Set.new()
    u1.sub = u16
    u1.source = {}
    u1.latest = nil
    u1.addCount = 0
    u1.promise = Promise.new(function(a1, a2) -- Line: 163; upvalues: u1 (ref)
        function u1.resolve(a1_2, ...) -- Line: 164; upvalues: a1 (val)
            a1(...)
        end

        function u1.reject(a1, ...) -- Line: 167; upvalues: a2 (val)
            a2(...)
        end
    end)
    local v2 = {
        next = function(a1, a2) -- Line: 175; upvalues: u1 (ref), iterateObserversSafely (upval); types: a2: userdata
            if u1.sub ~= nil then
                u1.latest = {"next", a2}
                iterateObserversSafely(u1.observers, "next", a2)
            end
        end,
        error = function(a1, a2)
            -- Line: 181
            -- upvalues: u1 (ref), Boolean (upval), Promise (upval), iterateObserversSafely (upval)
            local sub = u1.sub

            if sub ~= nil then
                if Boolean.toJSBoolean(sub) then
                    (Promise.delay(0)):andThen(function() -- Line: 188; upvalues: sub (val)
                        return sub:unsubscribe()
                    end)
                end

                u1.sub = nil
                u1.latest = {"error", a2}

                u1:reject(a2)
                iterateObserversSafely(u1.observers, "error", a2)
            end
        end,
        complete = function(a1) -- Line: 198; upvalues: u1 (ref), Boolean (upval), iterateObserversSafely (upval)
            if u1.sub ~= nil then
                local v1 = table.remove(u1.sources, 1)

                if not Boolean.toJSBoolean(v1) then
                    u1.sub = nil

                    if u1.latest == nil or u1.latest[1] ~= "next" then
                        u1:resolve()
                    else
                        u1:resolve(u1.latest[2])
                    end

                    iterateObserversSafely(u1.observers, "complete")

                    return
                end

                local v2 = Boolean.toJSBoolean(v1) and typeof(v1.andThen) == "function"

                if v2 then
                    v1:andThen(function(a1) -- Line: 216; upvalues: u1 (upval)
                        u1.sub = a1:subscribe(u1.handlers)
                    end)
                    return
                end

                u1.sub = v1:subscribe(u1.handlers)
            end
        end,
    }
    u1.handlers = v2

    function u1.cancel(a1, a2) -- Line: 227; upvalues: u1 (ref)
        u1:reject(a2)

        u1.sources = {}
        u1.handlers:complete()
    end

    u1.promise:catch(function() -- Line: 236
    end)

    if typeof(a1) == "function" then
        a1 = {Observable.new(a1)}
    end

    if not (Boolean.toJSBoolean(a1) and typeof(a1.andThen) == "function") then
        u1:start(a1)
    else
        a1:andThen(
            function(a1) -- Line: 246; upvalues: u1 (ref)
                u1:start(a1)
            end,
            function(...) -- Line: 248; upvalues: u1 (ref)
                u1.handlers:error(...)
            end
        )
    end

    return u1
end

function u39:start(a2) -- Line: 261; upvalues: u16 (val), Array (val)
    if self.sub ~= u16 then
        return
    end

    self.sources = Array.from(a2)
    self.handlers:complete()
end

function u39:deliverLastMessage(a2) -- Line: 278; upvalues: Boolean (val)
    if Boolean.toJSBoolean(self.latest) then
        local v1 = self.latest[1]
        local v2 = a2[v1]

        if Boolean.toJSBoolean(v2) then
            v2(a2, self.latest[2])
        end

        if self.sub == nil and v1 == "next" and a2.complete ~= nil then
            a2.complete(a2)
        end
    end
end

function u39:addObserver(a2) -- Line: 296
    if not self.observers:has(a2) then
        self:deliverLastMessage(a2)
        self.observers:add(a2)

        self.addCount = self.addCount + 1
    end
end

function u39:removeObserver(a2, a3) -- Line: 306; upvalues: Error (val); types: self: table, a3: boolean?
    if self.observers:delete(a2) then
        self.addCount = self.addCount - 1

        if self.addCount < 1 and not a3 then
            self.handlers:error((Error.new("Observable cancelled prematurely")))
        end
    end
end

function u39.cleanup(a1, a2) -- Line: 322; types: a1: table, a2: function
    local u2 = false
    local u3 = nil

    local function once() -- Line: 325; upvalues: u2 (ref), a1 (val), u3 (ref), a2 (val)
        if not u2 then
            u2 = true
            a1.observers:delete(u3)
            a2()
        end
    end

    u3 = {next = once, error = once, complete = once}
    local addCount = a1.addCount

    a1:addObserver(u3)

    a1.addCount = addCount
end

function u39.of(...) -- Line: 345; upvalues: Observable (val), u39 (val)
    return Observable.of(u39, ...)
end

function u39.from(...) -- Line: 349; upvalues: Observable (val), u39 (val)
    return Observable.from(u39, ...)
end

v1.Concast = u39

fixObservableSubclass(u39)

return v1