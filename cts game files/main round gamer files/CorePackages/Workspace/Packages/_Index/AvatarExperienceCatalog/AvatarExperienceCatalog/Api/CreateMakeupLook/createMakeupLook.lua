-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.CreateMakeupLook.createMakeupLook
-- Decompile time: 1.05 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local HttpService = game:GetService("HttpService")
local Parent = AvatarExperienceCatalog.Parent
local Url = (require(Parent.Http)).Url

require(Parent.LuauPolyfill)

return function(a1, a2) -- Line: 37; upvalues: Url (val), HttpService (val); types: a1: function, a2: table
    local v1, v2 = a1(
        ("%*v3/outfits/create"):format(Url.AVATAR_URL),
        "POST",
        {postBody = HttpService:JSONEncode(a2)}
    )
    return v1, v2
end