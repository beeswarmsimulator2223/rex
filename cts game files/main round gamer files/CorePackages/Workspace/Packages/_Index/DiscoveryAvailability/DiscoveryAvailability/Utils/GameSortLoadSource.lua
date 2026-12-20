-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAvailability.DiscoveryAvailability.Utils.GameSortLoadSource
-- Decompile time: 0.36 ms

local u1 = {}
return {
    GameSortLoadSourceType = {API = "API", ClientFallbackCache = "ClientFallbackCache"},
    setSortLoadSource = function(a1, a2) -- Line: 10; upvalues: u1 (val); types: a1: string, a2: string?
        if a2 then
            u1[a1] = a2
            return
        end

        u1[a1] = nil
    end,
    getSortLoadSource = function(a1) -- Line: 18; upvalues: u1 (val); types: a1: string
        return u1[a1]
    end,
}