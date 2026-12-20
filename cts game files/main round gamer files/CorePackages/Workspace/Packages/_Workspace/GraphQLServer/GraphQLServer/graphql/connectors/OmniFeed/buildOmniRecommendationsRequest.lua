-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.connectors.OmniFeed.buildOmniRecommendationsRequest
-- Decompile time: 1.34 ms

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local MakeOmniRecommendationsRequest = require(Parent.GraphQlShared).MakeOmniRecommendationsRequest

require(Parent.LuauPolyfill)
require(Parent.Fetch)

local function makeNetworkImpl(a1) -- Line: 11; types: a1: function
    return function(a1_2, a2, a3) -- Line: 12; upvalues: a1 (val); types: a1_2: string, a2: string, a3: table
        return a1(
            a1_2,
            {
                method = "POST",
                body = a3.postBody,
                headers = {["Content-Type"] = "application/json", Accept = "application/json"},
            }
        )
    end
end

return function(a1) -- Line: 24; upvalues: MakeOmniRecommendationsRequest (val)
    local function u1(a1_2, a2, a3) -- Line: 12; upvalues: a1 (val); types: a1_2: string, a2: string, a3: table
        return a1(
            a1_2,
            {
                method = "POST",
                body = a3.postBody,
                headers = {["Content-Type"] = "application/json", Accept = "application/json"},
            }
        )
    end

    return function(a1, a2, a3, a4) -- Line: 26; upvalues: MakeOmniRecommendationsRequest (upval), u1 (val)
        return MakeOmniRecommendationsRequest(u1, a1, a2, a3, a4)
    end
end