-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TextSize.TextSize.getTextSizeStore
-- Decompile time: 0.42 ms

local TextSize = script:FindFirstAncestor("TextSize")
return (require(TextSize.Parent.Signals)).createComputed((require(TextSize.createTextSizeStore)))