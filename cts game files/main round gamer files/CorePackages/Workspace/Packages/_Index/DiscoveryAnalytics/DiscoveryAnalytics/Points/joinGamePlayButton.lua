-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Points.joinGamePlayButton
-- Decompile time: 0.72 ms

local Parent = (script:FindFirstAncestor("DiscoveryAnalytics")).Parent
local ArgCheck = require(Parent.ArgCheck)
local u14 = game:DefineFastInt("LuaAppJoinGameFailureInfluxHundredthsPercentage", 0)

return function(a1, a2, a3) -- Line: 8; upvalues: ArgCheck (val), u14 (val)
    ArgCheck.isType(a2, "string", "documentName")

    a1:reportSeries(
        a2,
        a3 or {},
        u14
    )
end