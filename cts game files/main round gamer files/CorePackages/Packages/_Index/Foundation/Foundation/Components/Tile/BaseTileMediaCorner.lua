-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Tile.BaseTileMediaCorner
-- Decompile time: 0.66 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local getBaseTileMediaCorners = require(script.Parent.getBaseTileMediaCorners)
local useTokens = require(Foundation.Providers.Style.useTokens)

return React.memo(function(a1)
    -- Line: 15
    -- upvalues: useTokens (val), React (val), getBaseTileMediaCorners (val)
    -- types: a1: table
    return React.createElement("UICorner", getBaseTileMediaCorners(useTokens(), a1.isContained))
end)