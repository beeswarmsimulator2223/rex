-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.BlockContent
-- Decompile time: 1.09 ms

local u0 = {}
u0.__index = u0

function u0.new() -- Line: 18; upvalues: u0 (val)
    return (setmetatable(
        {_lineCount = 0, _sb = {}},
        u0
    ))
end

function u0.newString(a1) -- Line: 22; upvalues: u0 (val); types: a1: string
    return (setmetatable(
        {_lineCount = 0, _sb = {a1}},
        u0
    ))
end

function u0.add(a1, a2) -- Line: 26; types: a2: string
    if a1._lineCount ~= 0 then
        table.insert(a1._sb, "\n")
    end

    table.insert(a1._sb, a2)

    a1._lineCount = a1._lineCount + 1
end

function u0.getString(a1) -- Line: 34
    return table.concat(a1._sb)
end

return u0