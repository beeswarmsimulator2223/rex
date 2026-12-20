-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PioneerInviteFilter.PioneerInviteFilter.Requests.PostResolveShareLink
-- Decompile time: 0.76 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("PioneerInviteFilter")).Parent
local Url = (require(Parent.Http)).Url

return function(a1, a2, a3) -- Line: 7; upvalues: HttpService (val), Url (val); types: a2: string, a3: string
    return a1(
        string.format("%ssharelinks/v1/resolve-link", Url.APIS_URL),
        "POST",
        {postBody = HttpService:JSONEncode({linkId = a2, linkType = a3})}
    )
end