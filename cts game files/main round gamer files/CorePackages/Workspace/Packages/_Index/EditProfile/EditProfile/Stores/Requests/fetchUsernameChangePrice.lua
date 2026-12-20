-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Stores.Requests.fetchUsernameChangePrice
-- Decompile time: 0.81 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local Http = require(Parent.Http)
local HttpRequest = require(Parent.HttpRequest)
local Enums = require(EditProfile.Common.Enums)
local Url = Http.Url
local u20 = HttpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 19; upvalues: HttpRequest (val); types: a1: string
        return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
    end,
})

return function(a1) -- Line: 27; upvalues: Url (val), u20 (val), Enums (val); types: a1: string
    return (u20(string.format("%sv1/username/change/price", Url.AUTH_URL), Enums.RequestMethods.GET)):andThen(function(a1)
        -- Line: 30
        local responseBody = a1.responseBody
        return {
            priceInRobux = responseBody.priceInRobux,
            isFreeUsernameChange = responseBody.isFreeUsernameChange == true,
        }
    end)
end