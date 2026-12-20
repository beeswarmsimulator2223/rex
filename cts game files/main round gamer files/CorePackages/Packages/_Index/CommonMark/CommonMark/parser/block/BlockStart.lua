-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.parser.block.BlockStart
-- Decompile time: 1.49 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.parser.block.BlockParser)

local u10 = {}
u10.__index = u10

function u10.none() -- Line: 37
    return nil
end

function u10.of(...) -- Line: 42; upvalues: u10 (val)
    return (setmetatable(
        {
            _newIndex = -1,
            _newColumn = -1,
            _replaceActiveBlockParser = false,
            _replaceParagraphLines = 0,
            _blockParsers = {...},
        },
        u10
    ))
end

function u10.getBlockParsers(a1) -- Line: 52
    return a1._blockParsers
end

function u10.getNewIndex(a1) -- Line: 56
    return a1._newIndex
end

function u10.getNewColumn(a1) -- Line: 60
    return a1._newColumn
end

function u10.isReplaceActiveBlockParser(a1) -- Line: 64
    return a1._replaceActiveBlockParser
end

function u10.getReplaceParagraphLines(a1) -- Line: 68
    return a1._replaceParagraphLines
end

function u10.atIndex(a1, a2) -- Line: 73; types: a2: number
    a1._newIndex = a2
    return a1
end

function u10.atColumn(a1, a2) -- Line: 79; types: a2: number
    a1._newColumn = a2
    return a1
end

function u10.replaceActiveBlockParser(a1) -- Line: 85
    a1._replaceActiveBlockParser = true
    return a1
end

function u10.replaceParagraphLines(a1, a2) -- Line: 106; types: a2: number
    if not (a2 >= 1) then
        error("Lines must be >= 1")
    end

    a1._replaceParagraphLines = a2

    return a1
end

return u10