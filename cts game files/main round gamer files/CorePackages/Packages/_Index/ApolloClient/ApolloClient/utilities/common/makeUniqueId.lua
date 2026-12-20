-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.common.makeUniqueId
-- Decompile time: 2.04 ms

local v1 = {}
local Parent = script.Parent.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local u13 = LuauPolyfill.Map.new(nil)
local u14 = {
    "0",
    "1",
    "2",
    "3",
    "4",
    "5",
    "6",
    "7",
    "8",
    "9",
    "a",
    "b",
    "c",
    "d",
    "e",
    "f",
    "g",
    "h",
    "i",
    "j",
    "k",
    "l",
    "m",
    "n",
    "o",
    "p",
    "q",
    "r",
    "s",
    "t",
    "u",
    "v",
    "w",
    "x",
    "y",
    "z",
}

math.randomseed(os.clock())

local function uuid() -- Line: 59; upvalues: u14 (val)
    local v1 = ""

    for i = 1, 11 do
        v1 = v1 .. u14[math.random(1, 36)]
    end

    return v1
end

v1.uuid = uuid

function v1.makeUniqueId(a1) -- Line: 68; upvalues: uuid (val), Boolean (val), u13 (val); types: a1: string
    local v1 = uuid()
    local v2 = Boolean.toJSBoolean(u13:get(a1)) and u13:get(a1) or 1

    u13:set(a1, v2 + 1)

    return ("%s:%s:%s"):format(a1, tostring(v2), v1)
end

return v1