-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.jsutils.invariant
-- Decompile time: 4.14 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local console = LuauPolyfill.console
local Error = LuauPolyfill.Error
local v1 = {__index = Error}
local u14 = setmetatable(
    {},
    v1
)
u14.__index = u14

function u14.new(a1) -- Line: 20; upvalues: Error (val), u14 (val)
    local v1 = a1

    if a1 == nil then
        v1 = "Invariant Violation"
    end

    local v2 = Error.new(if typeof(v1) ~= "number" then v1 else ("%s: %s (see https://github.com/apollographql/invariant-packages)"):format("Invariant Violation", (tostring(v1))))
    v2.framesToPop = 1
    v2.name = "Invariant Violation"

    return (setmetatable(v2, u14))
end

local function invariant(a1, a2) -- Line: 43; upvalues: Boolean (val), u14 (val); types: a2: string?
    if not Boolean.toJSBoolean(a1) then
        error(u14.new(a2))
    end
end

local u17 = {"debug", "log", "warn", "error", "silent"}
local u26 = Array.indexOf(u17, "log")

local function wrapConsoleMethod(a1)
    -- Line: 53
    -- upvalues: Array (val), u17 (val), u26 (ref), Boolean (val), console (val)
    -- types: a1: string
    return function(...)
        -- Line: 54
        -- upvalues: Array (upval), u17 (upval), a1 (val), u26 (upval), Boolean (upval), console (upval)
        local v1 = Array.indexOf(u17, a1)

        if u26 <= v1 then
            return (Boolean.toJSBoolean(console[a1]) and console[a1] or console.log)(...)
        end
    end
end

local v2 = {}
local v3 = {}
local u30 = "debug"

function v3.debug(...)
    -- Line: 54
    -- upvalues: Array (val), u17 (val), u30 (val), u26 (ref), Boolean (val), console (val)
    local v1 = Array.indexOf(u17, u30)

    if u26 <= v1 then
        return (Boolean.toJSBoolean(console[u30]) and console[u30] or console.log)(...)
    end
end

local u32 = "log"

function v3.log(...) -- Line: 54; upvalues: Array (val), u17 (val), u32 (val), u26 (ref), Boolean (val), console (val)
    local v1 = Array.indexOf(u17, u32)

    if u26 <= v1 then
        return (Boolean.toJSBoolean(console[u32]) and console[u32] or console.log)(...)
    end
end

local u34 = "warn"

function v3.warn(...)
    -- Line: 54
    -- upvalues: Array (val), u17 (val), u34 (val), u26 (ref), Boolean (val), console (val)
    local v1 = Array.indexOf(u17, u34)

    if u26 <= v1 then
        return (Boolean.toJSBoolean(console[u34]) and console[u34] or console.log)(...)
    end
end

local u36 = "error"

function v3.error(...)
    -- Line: 54
    -- upvalues: Array (val), u17 (val), u36 (val), u26 (ref), Boolean (val), console (val)
    local v1 = Array.indexOf(u17, u36)

    if u26 <= v1 then
        return (Boolean.toJSBoolean(console[u36]) and console[u36] or console.log)(...)
    end
end

local v4 = {
    __call = function(a1, a2, a3) -- Line: 72; upvalues: Boolean (val), u14 (val); types: a3: string?
        if not Boolean.toJSBoolean(a2) then
            error(u14.new(a3))
        end
    end,
}
v2.invariant = setmetatable(v3, v4)
v2.InvariantError = u14

function v2.setVerbosity(a1) -- Line: 77; upvalues: u17 (val), u26 (ref), Array (val); types: a1: string
    local v1 = u17[u26]
    u26 = math.max(1, (Array.indexOf(u17, a1)))

    return v1
end

return v2