-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Api.fetchInternal
-- Decompile time: 0.48 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local HttpRequest = require(Parent.HttpRequest)

require(AvatarExperienceProfilePictureEditor.Common.Enums)

return HttpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 11; upvalues: HttpRequest (val); types: a1: string
        return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
    end,
})