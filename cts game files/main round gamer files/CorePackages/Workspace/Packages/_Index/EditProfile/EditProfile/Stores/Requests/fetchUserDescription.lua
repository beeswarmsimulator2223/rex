-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Stores.Requests.fetchUserDescription
-- Decompile time: 1.53 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local Http = require(Parent.Http)
local HttpRequest = require(Parent.HttpRequest)

require(Parent.DataHydration)

local Enums = require(EditProfile.Common.Enums)
local HttpService = game:GetService("HttpService")
local FFlagEditProfileUseProfilePlatformBio = require(EditProfile.Flags.FFlagEditProfileUseProfilePlatformBio)
local Url = Http.Url
local u32 = HttpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 18; upvalues: HttpRequest (val); types: a1: string
        return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
    end,
})

return function(a1)
    -- Line: 23
    -- upvalues: FFlagEditProfileUseProfilePlatformBio (val), u32 (val), Url (val), Enums (val), HttpService (val)
    -- types: a1: string
    if FFlagEditProfileUseProfilePlatformBio then
        return (u32(
            Url.APIS_URL .. "profile-platform-api/v1/profiles/get",
            Enums.RequestMethods.POST,
            {
                postBody = HttpService:JSONEncode({
                    profileType = "User",
                    includeComponentOrdering = false,
                    profileId = a1,
                    components = {{component = "About"}},
                }),
            }
        )):andThen(function(a1) -- Line: 32
            local components = a1.responseBody.components
            local About = components and components.About

            return About and About.description or ""
        end)
    end

    return ((u32(string.format("%s/users/%s", Url.USERS_URL, a1), Enums.RequestMethods.GET)):andThen(function(a1)
        -- Line: 42
        return a1.responseBody.description or ""
    end)):catch(function(a1) -- Line: 45
        error(a1)
    end)
end