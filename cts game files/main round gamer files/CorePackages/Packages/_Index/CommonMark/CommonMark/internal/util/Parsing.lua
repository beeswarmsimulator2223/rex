-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.util.Parsing
-- Decompile time: 0.58 ms

return {
    CODE_BLOCK_INDENT = 4,
    columnsToNextTabStop = function(a1) -- Line: 8; types: a1: number
        return 4 - a1 % 4
    end,
}