-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.parser.beta.Position
-- Decompile time: 1.98 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2) -- Line: 18; upvalues: u0 (val); types: a1: number, a2: number
    return (setmetatable(
        {lineIndex = a1, index = a2},
        u0
    ))
end

function u0.equals(a1, a2) -- Line: 30
    if a1 == a2 then
        return true
    end

    if a2 == nil then
        return false
    end

    local v1 = false

    if a1.lineIndex == a2.lineIndex then
        v1 = a1.index == a2.index
    end

    return v1
end

local function compare(a1, a2) -- Line: 42; types: a1: number, a2: number
    if a1 < a2 then
        return -1
    end

    if a1 == a2 then
        return 0
    end

    return 1
end

function u0.compareTo(a1, a2) -- Line: 46
    local lineIndex = a1.lineIndex
    local lineIndex_2 = a2.lineIndex
    local v1 = if not (lineIndex < lineIndex_2) then if lineIndex ~= lineIndex_2 then 1 else 0 else -1

    if v1 ~= 0 then
        return v1
    end

    local index_2 = a1.index
    local index = a2.index

    if index_2 < index then
        return -1
    end

    if index_2 == index then
        return 0
    end

    return 1
end

return u0