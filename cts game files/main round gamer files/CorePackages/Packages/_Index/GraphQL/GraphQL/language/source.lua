-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.language.source
-- Decompile time: 1.39 ms

local Parent = script.Parent.Parent
local inspect = require(Parent.jsutils.inspect).inspect
local devAssert = require(Parent.jsutils.devAssert).devAssert
local instanceOf = require(Parent.jsutils.instanceOf)
local u17 = {}
u17.__index = u17

function u17.new(a1, a2, a3)
    -- Line: 39
    -- upvalues: devAssert (val), inspect (val), u17 (val)
    -- types: a1: string, a2: string?, a3: table?
    local v1 = inspect(a1)
    devAssert(typeof(a1) == "string", "Body must be a string. Received: " .. v1 .. ".")

    local v2 = {body = a1, name = a2 or "GraphQL request", locationOffset = a3 or {line = 1, column = 1}}
    devAssert(0 < v2.locationOffset.line, "line in locationOffset is 1-indexed and must be positive.")
    devAssert(0 < v2.locationOffset.column, "column in locationOffset is 1-indexed and must be positive.")

    return (setmetatable(v2, u17))
end

function u17.__tostring(a1) -- Line: 61
    return "{table Source}"
end

function isSource(a1) -- Line: 71; upvalues: instanceOf (val), u17 (val)
    return instanceOf(a1, u17)
end

return {Source = u17, isSource = isSource}