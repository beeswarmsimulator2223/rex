-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.IndexTree
-- Decompile time: 0.83 ms

local assignIndex
local Markdown = script:FindFirstAncestor("Markdown")

require(Markdown.Types)

function assignIndex(a1, a2) -- Line: 4; upvalues: assignIndex (val); types: a2: number
    a1.index = a2

    if a1.children then
        for i, j in a1.children do
            assignIndex(j, i)
        end
    end
end

return function(a1) -- Line: 13; upvalues: assignIndex (val)
    a1.index = 1

    if a1.children then
        for i, j in a1.children do
            assignIndex(j, i)
        end
    end

    return a1
end