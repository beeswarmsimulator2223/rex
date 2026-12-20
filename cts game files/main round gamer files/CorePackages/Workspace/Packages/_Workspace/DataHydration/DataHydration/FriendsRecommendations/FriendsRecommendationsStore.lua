-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.FriendsRecommendations.FriendsRecommendationsStore
-- Decompile time: 0.62 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local u16 = (require(Parent.Signals)).createComputed((require(script.Parent.createFriendsRecommendationsStore)))

return {
    get = function() -- Line: 11; upvalues: u16 (val)
        return u16(false)
    end,
}