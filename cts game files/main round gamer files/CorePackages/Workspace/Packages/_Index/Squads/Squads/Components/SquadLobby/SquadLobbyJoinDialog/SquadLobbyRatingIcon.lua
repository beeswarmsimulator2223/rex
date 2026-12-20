-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobbyJoinDialog.SquadLobbyRatingIcon
-- Decompile time: 1.06 ms

local Parent = script:FindFirstAncestor("Squads").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens

return function(a1) -- Line: 17; upvalues: useTokens (val), React (val), Foundation (val); types: a1: table
    local v1 = 52 * useTokens().Config.UI.Scale
    return React.createElement(
        Foundation.Image,
        {
            Image = a1.image,
            ScaleType = Enum.ScaleType.Fit,
            Size = UDim2.fromOffset(math.round(v1 * a1.aspectRatio), (math.round(v1))),
            testId = a1.testId,
        }
    )
end