-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.text.AsciiMatcher
-- Decompile time: 1.97 ms

local byte = string.byte
local u1 = {}
u1.__index = u1
local u2 = {}
u2.__index = u2

function u1.new(a1) -- Line: 33; upvalues: u1 (val)
    return (setmetatable(
        {_set = a1._set},
        u1
    ))
end

function u1.matches(a1, a2) -- Line: 37; types: a2: number
    return a1._set[a2] == true
end

function u1.newBuilder(a1) -- Line: 41; upvalues: u2 (val)
    return u2.new(table.clone(a1._set))
end

function u1.builder() -- Line: 45; upvalues: u2 (val)
    return u2.new({})
end

function u1.builderMatcher(a1) -- Line: 49; upvalues: u2 (val)
    return u2.new(table.clone(a1._set))
end

function u2.new(a1) -- Line: 53; upvalues: u2 (val); types: a1: table
    return (setmetatable(
        {_set = a1},
        u2
    ))
end

function u2:c(a2) -- Line: 57; types: a2: number
    if a2 > 127 then
        error("Can only match ASCII characters")
    end

    self._set[a2] = true

    return self
end

function u2.anyOf(a1, a2) -- Line: 65; upvalues: byte (val); types: a2: string
    local v1 = #a2 - 1

    for i = 0, v1 do
        a1:c((byte(a2, i + 1)))
    end

    return a1
end

function u2.anyOfSet(a1, a2) -- Line: 73; types: a2: table
    for i in a2 do
        a1:c(i)
    end

    return a1
end

function u2.range(a1, a2, a3) -- Line: 80; types: a2: number, a3: number
    for i = a2, a3 do
        a1:c(i)
    end

    return a1
end

function u2.build(a1) -- Line: 87; upvalues: u1 (val)
    return u1.new(a1)
end

u1.Builder = u2

return u1