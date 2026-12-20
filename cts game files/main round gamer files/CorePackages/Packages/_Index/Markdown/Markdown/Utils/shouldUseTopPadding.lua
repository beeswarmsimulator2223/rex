-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Utils.shouldUseTopPadding
-- Decompile time: 0.51 ms

local Markdown = script:FindFirstAncestor("Markdown")
require(Markdown.Types)

return function(a1) -- Line: 5
    return a1.offset ~= 0
end