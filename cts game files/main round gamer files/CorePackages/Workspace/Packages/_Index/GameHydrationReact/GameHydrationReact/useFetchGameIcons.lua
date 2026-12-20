-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameHydrationReact.GameHydrationReact.useFetchGameIcons
-- Decompile time: 0.56 ms

local GameHydrationReact = script:FindFirstAncestor("GameHydrationReact")
local Parent = GameHydrationReact.Parent

require(Parent.DataHydration)

local useGameIconsForSize = require(GameHydrationReact.useGameIconsForSize)

return function(a1, a2) -- Line: 16; upvalues: useGameIconsForSize (val); types: a1: table
    return useGameIconsForSize(a1, a2, true)
end