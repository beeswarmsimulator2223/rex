-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GraphQlShared.GraphQlShared.OmniRecommendations.MockOmniRecommendationsRequest
-- Decompile time: 0.58 ms

local Parent = (script:FindFirstAncestor("GraphQlShared")).Parent
local Promise = require(Parent.Promise)

return {
    SuccessfulRequest = function(a1) -- Line: 5; upvalues: Promise (val)
        return function(a1_2, a2, a3, a4, a5) -- Line: 6; upvalues: a1 (val), Promise (upval)
            return Promise.resolve({
                responseCode = 200,
                responseTimeMs = 480,
                isJSONValid = true,
                a1,
                responseBody = a1,
            })
        end
    end,
}