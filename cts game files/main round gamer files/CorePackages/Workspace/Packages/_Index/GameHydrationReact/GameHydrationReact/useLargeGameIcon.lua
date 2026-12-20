-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameHydrationReact.GameHydrationReact.useLargeGameIcon
-- Decompile time: 0.46 ms

local GameHydrationReact = script:FindFirstAncestor("GameHydrationReact")
local Parent = GameHydrationReact.Parent
local DataHydration = require(Parent.DataHydration)
local useGameIconForSize = require(GameHydrationReact.useGameIconForSize)

return function(a1) -- Line: 9; upvalues: useGameIconForSize (val), DataHydration (val)
    return useGameIconForSize(a1, DataHydration.Game.GameIconSize.Large)
end