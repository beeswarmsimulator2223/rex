-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.parser.block.BlockContinue
-- Decompile time: 0.98 ms

local u0 = {}
u0.__index = u0

local function new(a1, a2, a3) -- Line: 23; upvalues: u0 (val); types: a1: number, a2: number, a3: boolean
    return (setmetatable(
        {_newIndex = a1, _newColumn = a2, _finalize = a3},
        u0
    ))
end

function u0.none() -- Line: 31
    return nil
end

function u0.atIndex(a1) -- Line: 35; upvalues: u0 (val); types: a1: number
    return (setmetatable(
        {_newColumn = -1, _finalize = false, _newIndex = a1},
        u0
    ))
end

function u0.atColumn(a1) -- Line: 39; upvalues: u0 (val); types: a1: number
    return (setmetatable(
        {_newIndex = -1, _finalize = false, _newColumn = a1},
        u0
    ))
end

function u0.finished() -- Line: 43; upvalues: u0 (val)
    return (setmetatable(
        {_newIndex = -1, _newColumn = -1, _finalize = true},
        u0
    ))
end

function u0.getNewIndex(a1) -- Line: 47
    return a1._newIndex
end

function u0.getNewColumn(a1) -- Line: 51
    return a1._newColumn
end

function u0.isFinalize(a1) -- Line: 55
    return a1._finalize
end

return u0