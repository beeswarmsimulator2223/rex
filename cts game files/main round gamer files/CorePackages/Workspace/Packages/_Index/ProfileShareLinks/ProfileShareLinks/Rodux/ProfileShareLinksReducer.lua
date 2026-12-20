-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileShareLinks.ProfileShareLinks.Rodux.ProfileShareLinksReducer
-- Decompile time: 0.80 ms

local ProfileShareLinks = script:FindFirstAncestor("ProfileShareLinks")
local Parent = ProfileShareLinks.Parent
local Rodux = require(Parent.Rodux)
local Networking = require(ProfileShareLinks.Networking.Networking)
local createReducer = Rodux.createReducer
local v1 = {}

v1[Networking.ShareLinksNetworking.GetOrGenerateLink.Succeeded.name] = function(a1, a2) -- Line: 10
    return a2.responseBody
end

return createReducer(
    {},
    v1
)