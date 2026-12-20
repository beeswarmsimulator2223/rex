-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.ButtonHeightSizeKeyByInputSize
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("GamePlayButton")).Parent
local InputSize = require(Parent.Foundation).Enums.InputSize

return {
    [InputSize.XSmall] = "Size_600",
    [InputSize.Small] = "Size_800",
    [InputSize.Medium] = "Size_1000",
    [InputSize.Large] = "Size_1200",
}