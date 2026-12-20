-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ApolloLocalState.ApolloLocalState.typePolicies.ProfileInsightsPages
-- Decompile time: 0.50 ms

local mergeLists = require(script.Parent.utils.mergeLists)
return {
    fields = {
        profileInsights = {
            merge = function(a1, a2, a3) -- Line: 6; upvalues: mergeLists (val)
                return mergeLists(a2, a3)
            end,
        },
    },
}