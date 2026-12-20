-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameHydrationReact.GameHydrationReact.useGameIcons
-- Decompile time: 0.37 ms

local GameHydrationReact = script:FindFirstAncestor("GameHydrationReact")
local Parent = GameHydrationReact.Parent

require(Parent.DataHydration)

local useGameIconsForSize = require(GameHydrationReact.useGameIconsForSize)

return function(a1, a2) -- Line: 14; upvalues: useGameIconsForSize (val); types: a1: table
    return useGameIconsForSize(a1, a2)
end