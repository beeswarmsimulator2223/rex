-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialExperienceJoin.SocialExperienceJoin.Networking.PurchaseProductById
-- Decompile time: 1.37 ms

local SocialExperienceJoin = script:FindFirstAncestor("SocialExperienceJoin")
local Parent = SocialExperienceJoin.Parent
local Url = (require(Parent.Http)).Url

return (require(SocialExperienceJoin.Networking.myRoduxNetworking)).POST(
    script.Name,
    function(a1, a2, a3) -- Line: 19; upvalues: Url (val); types: a2: string, a3: table?
        local v1 = a3 or {}
        return ((((a1(Url.ECONOMY_URL):path("v1")):path("purchases")):path("products")):id(a2)):body(v1)
    end
)