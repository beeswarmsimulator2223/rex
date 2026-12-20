-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.isSearchTypeInOmniSearch
-- Decompile time: 0.43 ms

local Parent = (script:FindFirstAncestor("DiscoveryUtils")).Parent
local SearchTypes = require(Parent.RobloxAppEnums).SearchTypes

return function(a1) -- Line: 4; upvalues: SearchTypes (val)
    if a1 ~= SearchTypes.Games
        and a1 ~= SearchTypes.Players
        and a1 ~= SearchTypes.Auto
        and a1 ~= SearchTypes.TopResults then
        return false
    end

    return true
end