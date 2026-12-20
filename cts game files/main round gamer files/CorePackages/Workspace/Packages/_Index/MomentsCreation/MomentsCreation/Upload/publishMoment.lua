-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Upload.publishMoment
-- Decompile time: 1.39 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent

require(Parent.MomentsTypes)

local isAvatarMoment = require(MomentsCreation.Utils.isAvatarMoment)
local makeMomentMetadata = require(MomentsCreation.Utils.makeMomentMetadata)
local makeRegistrationInfo = require(MomentsCreation.Utils.makeRegistrationInfo)
local createMoment = require(MomentsCreation.Upload.createMoment)
local FFlagMomentsCreateAvatarPosts = require(Parent.SharedFlags).FFlagMomentsCreateAvatarPosts

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 33
    -- upvalues: FFlagMomentsCreateAvatarPosts (val), isAvatarMoment (val), MomentsCreation (val)
    -- upvalues: makeMomentMetadata (val), makeRegistrationInfo (val), createMoment (val)
    -- types: a3: string, a4: string?, a5: number?, a6: boolean?
    if FFlagMomentsCreateAvatarPosts and isAvatarMoment(a1) then
        return require(MomentsCreation.Upload.createAvatarMoment)(a1, a2, a3, a4, a6)
    end

    local v1 = makeMomentMetadata(a1, a3, a2, a5, a6)
    createMoment(a1, v1, makeRegistrationInfo(a1, v1), a4)

    return nil
end