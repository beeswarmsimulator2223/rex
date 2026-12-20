-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Requests.getCurrentlyWearingSavedOutfitId
-- Decompile time: 0.66 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)

return function(a1) -- Line: 11; upvalues: Http (val), HttpClient (val)
    return HttpClient.asPromise(
        HttpClient.fetch({
            method = "GET",
            analyticsKey = "avatar-experience.get-currently-wearing-saved-outfit",
            legacy = true,
            url = ("%*v1/avatar/currently-wearing-saved-outfit"):format(Http.Url.AVATAR_URL),
            network = a1,
            decode = function(a1) -- Line: 20; types: a1: table
                local savedOutfitId = a1.savedOutfitId

                if savedOutfitId ~= nil then
                    return (tostring(savedOutfitId))
                end

                return nil
            end,
        })
    )
end