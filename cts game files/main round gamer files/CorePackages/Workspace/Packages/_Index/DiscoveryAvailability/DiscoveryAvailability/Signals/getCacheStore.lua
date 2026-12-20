-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAvailability.DiscoveryAvailability.Signals.getCacheStore
-- Decompile time: 0.40 ms

local Parent = (script:FindFirstAncestor("DiscoveryAvailability")).Parent
local Signals = require(Parent.Signals)

require(script.Parent.CacheStoreTypes)

return Signals.createComputed(function() -- Line: 15; upvalues: Signals (val)
    local v1, v2 = Signals.createSignal(nil)
    return {getHomePageDataSource = v1, setHomePageDataSource = v2}
end)