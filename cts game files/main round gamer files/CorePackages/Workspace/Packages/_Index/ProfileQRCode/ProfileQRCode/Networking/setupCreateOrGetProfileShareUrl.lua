-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Networking.setupCreateOrGetProfileShareUrl
-- Decompile time: 0.58 ms

local Parent = (script:FindFirstAncestor("ProfileQRCode")).Parent
local Http = require(Parent.Http)

local function u9(a1, a2) -- Line: 10; upvalues: Http (val); types: a1: function
    return ((a1(Http.Url.APIS_URL .. "sharelinks"):path("v1")):path("get-or-create-link")):body({linkType = "Profile"})
end

return {
    profileLinkType = "Profile",
    buildUrl = u9,
    setupRequest = function(a1) -- Line: 17; upvalues: u9 (val)
        return a1.POST(script.Name, u9)
    end,
}