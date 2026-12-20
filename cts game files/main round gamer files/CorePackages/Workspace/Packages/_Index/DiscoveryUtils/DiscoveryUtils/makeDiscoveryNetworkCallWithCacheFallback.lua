-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.makeDiscoveryNetworkCallWithCacheFallback
-- Decompile time: 1.23 ms

local DiscoveryUtils = script:FindFirstAncestor("DiscoveryUtils")
local Parent = DiscoveryUtils.Parent

require(Parent.LuauPolyfill)

local Promise = require(Parent.Promise)
local DiscoveryClientAppStorage = require(DiscoveryUtils.DiscoveryClientAppStorage)

return function(a1, a2, a3) -- Line: 20; upvalues: DiscoveryClientAppStorage (val), Promise (val); types: a3: number
    return (a1:andThen(function(a1) -- Line: 26
        return a1
    end)):catch(function(a1)
        -- Line: 29
        -- upvalues: DiscoveryClientAppStorage (upval), a2 (val), a3 (val), Promise (upval)
        local success, err = pcall(function()
            -- Line: 30
            -- upvalues: DiscoveryClientAppStorage (upval), a2 (upval), a3 (upval)
            return DiscoveryClientAppStorage.getJsonStorageData(a2, a3)
        end)

        if not success then
            return Promise.reject(err)
        end

        if err then
            return Promise.resolve({isFromCache = true, responseBody = err})
        end

        return Promise.reject(a1)
    end)
end