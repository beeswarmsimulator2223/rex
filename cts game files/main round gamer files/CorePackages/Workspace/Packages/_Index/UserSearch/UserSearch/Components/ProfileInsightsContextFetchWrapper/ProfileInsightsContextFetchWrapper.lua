-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Components.ProfileInsightsContextFetchWrapper.ProfileInsightsContextFetchWrapper
-- Decompile time: 0.89 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent

require(Parent.React)

local usePaginatedProfileInsightsFetch = require(script.Parent.usePaginatedProfileInsightsFetch)
require(UserSearch.Common.LocalTypes)

return function(a1) -- Line: 17; upvalues: usePaginatedProfileInsightsFetch (val); types: a1: table
    local v1 = {}
    local users = a1.users or {}
    v1.users = users
    v1.searchKeyword = a1.searchParameters.searchKeyword

    return a1.renderComponent(
        usePaginatedProfileInsightsFetch(v1) or {}
    )
end