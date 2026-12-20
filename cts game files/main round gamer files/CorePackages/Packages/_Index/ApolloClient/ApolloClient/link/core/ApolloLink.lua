-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.core.ApolloLink
-- Decompile time: 9.96 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local invariant_2 = require(Parent_2.jsutils.invariant)
local InvariantError = invariant_2.InvariantError
local invariant = invariant_2.invariant
local Observable = require(Parent_2.utilities).Observable

require(script.Parent.types)

local utils = require(script.Parent.Parent.utils)
local validateOperation = utils.validateOperation
local createOperation = utils.createOperation
local transformOperation = utils.transformOperation
local u36 = {}
u36.__index = u36

local function passthrough(a1, a2, a3) -- Line: 53; upvalues: Boolean (val), Observable (val); types: a1: table
    if Boolean.toJSBoolean(a3) then
        return (a3(a2))
    end

    return Observable.of()
end

local function toLink(a1) -- Line: 61; upvalues: u36 (val)
    if typeof(a1) == "function" then
        return u36.new(a1)
    end

    return a1
end

local function isTerminating(a1) -- Line: 69; types: a1: table
    return (debug.info(a1.request, "a")) <= 2
end

local v2 = {__index = Error}
local u43 = setmetatable(
    {},
    v2
)
u43.__index = u43

function u43.new(a1, a2) -- Line: 79; upvalues: Error (val), u43 (val); types: a1: string?, a2: table?
    local v1 = Error.new(a1)
    v1.link = a2

    return (setmetatable(v1, u43))
end

function u36.empty() -- Line: 86; upvalues: u36 (val), Observable (val)
    return u36.new(function(a1) -- Line: 87; upvalues: Observable (upval)
        return Observable.of()
    end)
end

function u36.from(a1) -- Line: 92; upvalues: u36 (val), Array (val), toLink (val)
    if #a1 == 0 then
        return u36.empty()
    end

    return (Array.reduce(
        Array.map(a1, toLink, nil),
        function(a1, a2) -- Line: 96
            return a1:concat(a2)
        end
    ))
end

function u36.split_(a1, a2, a3)
    -- Line: 101
    -- upvalues: u36 (val), Boolean (val), passthrough (val), Observable (val)
    -- types: a1: function
    local u37
    local u10 = if typeof(a2) ~= "function" then a2 else u36.new(a2)

    if not Boolean.toJSBoolean(a3) or a3 == nil then
        local v1 = u36.new(passthrough)
        u37 = if typeof(v1) ~= "function" then v1 else u36.new(v1)
    else
        u37 = if typeof(a3) ~= "function" then a3 else u36.new(a3)
    end

    if (debug.info(u10.request, "a")) <= 2 and (debug.info(u37.request, "a")) <= 2 then
        return (u36.new(function(a1_2, a2)
            -- Line: 115
            -- upvalues: a1 (val), u10 (val), Boolean (upval), Observable (upval), u37 (ref)
            local v1

            if a1(a2) then
                v1 = u10:request(a2)
                return Boolean.toJSBoolean(v1) and v1 or Observable.of()
            end

            v1 = u37:request(a2)

            return Boolean.toJSBoolean(v1) and v1 or Observable.of()
        end))
    end

    return (u36.new(function(a1_2, a2, a3)
        -- Line: 125
        -- upvalues: a1 (val), u10 (val), Boolean (upval), Observable (upval), u37 (ref)
        local v1

        if a1(a2) then
            v1 = u10:request(a2, a3)
            return Boolean.toJSBoolean(v1) and v1 or Observable.of()
        end

        v1 = u37:request(a2, a3)

        return Boolean.toJSBoolean(v1) and v1 or Observable.of()
    end))
end

function u36.execute(a1, a2)
    -- Line: 137
    -- upvalues: createOperation (val), transformOperation (val), validateOperation (val), Boolean (val)
    -- upvalues: Observable (val)
    -- types: a1: table
    local v1 = a1:request((createOperation(a2.context, (transformOperation((validateOperation(a2)))))))
    return Boolean.toJSBoolean(v1) and v1 or Observable.of()
end

function u36.concat_(a1, a2)
    -- Line: 142
    -- upvalues: u36 (val), invariant (val), u43 (val), Boolean (val), Observable (val)
    local u9 = if typeof(a1) ~= "function" then a1 else u36.new(a1)

    if (debug.info(u9.request, "a")) <= 2 then
        invariant.warn(u43.new("You are calling concat on a terminating link, which will have no effect", u9))
        return u9
    end

    local u38 = if typeof(a2) ~= "function" then a2 else u36.new(a2)

    if (debug.info(u38.request, "a")) <= 2 then
        return u36.new(function(a1, a2)
            -- Line: 153
            -- upvalues: u9 (val), u38 (val), Boolean (upval), Observable (upval)
            local v1 = u9:request(
                a2,
                function(a1) -- Line: 154; upvalues: u38 (upval), Boolean (upval), Observable (upval)
                    local v1 = u38:request(a1)
                    return Boolean.toJSBoolean(v1) and v1 or Observable.of()
                end
            )
            return Boolean.toJSBoolean(v1) and v1 or Observable.of()
        end)
    end

    return u36.new(function(a1, a2, a3)
        -- Line: 161
        -- upvalues: u9 (val), u38 (val), Boolean (upval), Observable (upval)
        local v1 = u9:request(
            a2,
            function(a1) -- Line: 162; upvalues: u38 (upval), a3 (val), Boolean (upval), Observable (upval)
                local v1 = u38:request(a1, a3)
                return Boolean.toJSBoolean(v1) and v1 or Observable.of()
            end
        )
        return Boolean.toJSBoolean(v1) and v1 or Observable.of()
    end)
end

function u36.new(a1) -- Line: 171; upvalues: Boolean (val), u36 (val)
    local v1 = {}

    if Boolean.toJSBoolean(a1) then
        v1.request = a1
    end

    return (setmetatable(v1, u36))
end

function u36.split(a1, a2, a3, a4)
    -- Line: 179
    -- upvalues: u36 (val), Boolean (val), passthrough (val)
    -- types: a1: table, a2: function
    local split_ = u36.split_
    return a1:concat((split_(a2, a3, Boolean.toJSBoolean(a4) and a4 or u36.new(passthrough))))
end

function u36.concat(a1, a2) -- Line: 189; upvalues: u36 (val)
    return u36.concat_(a1, a2)
end

function u36.request(a1, a2, a3) -- Line: 193; upvalues: InvariantError (val)
    error(InvariantError.new("request is not implemented"))
end

function u36.onError(a1, a2, a3) -- Line: 197; upvalues: Boolean (val)
    if Boolean.toJSBoolean(a3) and a3 ~= nil and Boolean.toJSBoolean(a3.error) then
        a3:error(a2)
        return false
    end

    error(a2)
end

function u36.setOnError(a1, a2) -- Line: 213
    a1.onError = a2
    return a1
end

v1.ApolloLink = u36

return v1