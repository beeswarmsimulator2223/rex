-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CloudClientOffer.CloudClientOffer.Stores.GetCloudClientSessionStore.createCloudClientSessionStore
-- Decompile time: 0.73 ms

return function() -- Line: 8
    local u0 = {}
    return {
        isPlaceRefused = function(a1) -- Line: 11; upvalues: u0 (val); types: a1: string
            return u0[a1] == true
        end,
        markPlaceRefused = function(a1) -- Line: 15; upvalues: u0 (val); types: a1: string
            u0[a1] = true
        end,
        reset = function() -- Line: 19; upvalues: u0 (val)
            table.clear(u0)
        end,
    }
end