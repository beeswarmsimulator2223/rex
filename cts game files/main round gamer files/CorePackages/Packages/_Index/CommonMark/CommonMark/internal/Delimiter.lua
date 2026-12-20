-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.Delimiter
-- Decompile time: 2.33 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.node.Text)

local u9 = {}
u9.__index = u9

function u9.new(a1, a2, a3, a4, a5)
    -- Line: 35
    -- upvalues: u9 (val)
    -- types: a1: table, a2: number, a3: boolean, a4: boolean
    return (setmetatable(
        {
            characters = a1,
            delimiterChar = a2,
            _canOpen = a3,
            _canClose = a4,
            previous = a5,
            _originalLength = #a1,
        },
        u9
    ))
end

function u9.canOpen(a1) -- Line: 53
    return a1._canOpen
end

function u9.canClose(a1) -- Line: 57
    return a1._canClose
end

function u9:length() -- Line: 61
    return #self.characters
end

function u9.originalLength(a1) -- Line: 65
    return a1._originalLength
end

function u9.getOpener(a1) -- Line: 69
    return a1.characters[#a1.characters]
end

function u9.getCloser(a1) -- Line: 73
    return a1.characters[1]
end

function u9.getOpeners(a1, a2) -- Line: 80; types: a2: number
    if not (a2 >= 1) or not (a2 <= a1:length()) then
        error((("length must be between 1 and %*, was %*"):format(a1:length(), a2)))
    end

    return table.move(
        a1.characters,
        #a1.characters - a2 + 1,
        #a1.characters,
        1,
        {}
    )
end

function u9.getClosers(a1, a2) -- Line: 89; types: a2: number
    if not (a2 >= 1) or not (a2 <= a1:length()) then
        error((("length must be between 1 and %*, was %*"):format(a1:length(), a2)))
    end

    return table.move(
        a1.characters,
        1,
        a2,
        1,
        {}
    )
end

return u9