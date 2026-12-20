-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-1.1.0"].mock.Matchers.toHaveBeenCalledWith
-- Decompile time: 2.97 ms

local Parent = script.Parent.Parent
local MagicMock = require(Parent.MagicMock)
local Spy = require(Parent.Spy)
local AnyCallMatches = require(Parent.AnyCallMatches)
local fmtArgs = require(Parent.fmtArgs)
local symbols = require(Parent.symbols)

local function getLiteralPredicate(a1) -- Line: 8
    return function(a1_2) -- Line: 9; upvalues: a1 (val)
        return a1_2 == a1
    end
end

local function isPredicate(a1) -- Line: 14; upvalues: symbols (val), MagicMock (val)
    if type(a1) == "table" and a1[symbols.isPredicate] then
        return not MagicMock.is(a1)
    end
end

return function(a1, ...)
    -- Line: 20
    -- upvalues: MagicMock (val), Spy (val), symbols (val), AnyCallMatches (val), fmtArgs (val)
    local v1 = MagicMock.is(a1) or Spy.is(a1)

    if not v1 then
        return {
            pass = false,
            message = string.format("expect(mock) must be a MagicMock or Spy when .toHaveBeenCalledWith is used. Given %s instead", (tostring(a1))),
        }
    end

    local v2 = table.pack(...)
    local v3 = {}
    local v4 = a1

    for i, v in ipairs(v2) do
        if not (if type(v) ~= "table" then
            nil
        else
            if not v[symbols.isPredicate] then nil else not MagicMock.is(v)) then
            table.insert(
                v3,
                function(a1) -- Line: 9; upvalues: v (val)
                    return a1 == v
                end
            )
        else
            table.insert(v3, v.predicate)
        end
    end

    local v5, v6 = AnyCallMatches.predicates(v4, table.unpack(v3))
    local v7 = {pass = v5}
    local v8 = v5
        and string.format("Expected %s to never have been called with args: %s", tostring(v4), fmtArgs(v2))
        or string.format("Expected %s to have been called with args: %s", tostring(v4), v6)
    v7.message = v8

    return v7
end