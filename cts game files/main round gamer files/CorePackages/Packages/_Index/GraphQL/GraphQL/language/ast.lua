-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.language.ast
-- Decompile time: 1.71 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.LuauPolyfill)
require(script.Parent.source)
require(script.Parent.tokenKind)

local u17 = {}
u17.__index = u17

function u17.new(a1, a2, a3) -- Line: 50; upvalues: u17 (val); types: a1: table, a2: table
    return (setmetatable(
        {
            start = a1.start,
            _end = a2._end,
            startToken = a1,
            endToken = a2,
            source = a3,
        },
        u17
    ))
end

function u17.toJSON(a1) -- Line: 62
    return {start = a1.start, _end = a1._end}
end

local u20 = {}
u20.__index = u20

function u20.new(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 138
    -- upvalues: u20 (val)
    -- types: a2: number, a3: number, a4: number, a5: number, a6: table?, a7: string?
    return (setmetatable(
        {
            kind = a1,
            start = a2,
            _end = a3,
            line = a4,
            column = a5,
            value = a7,
            prev = a6,
            next = nil,
        },
        u20
    ))
end

function u20.toJSON(a1) -- Line: 161
    return {kind = a1.kind, value = a1.value, line = a1.line, column = a1.column}
end

return {
    Location = u17,
    Token = u20,
    isNode = function(a1) -- Line: 181
        local v1 = false

        if typeof(a1) == "table" then
            v1 = typeof(a1.kind) == "string"
        end

        return v1
    end,
}