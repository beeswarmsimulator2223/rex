-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Upload.publishMomentWithUpload
-- Decompile time: 0.91 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent

require(Parent.MomentsTypes)

local makeMomentMetadata = require(MomentsCreation.Utils.makeMomentMetadata)
local makeRegistrationInfo = require(MomentsCreation.Utils.makeRegistrationInfo)
local uploadMoment = require(MomentsCreation.Upload.uploadMoment)

return function(a1, a2, a3, a4)
    -- Line: 39
    -- upvalues: makeMomentMetadata (val), makeRegistrationInfo (val), uploadMoment (val)
    -- types: a3: string, a4: table
    local v1 = makeMomentMetadata(a1, a3, a2, a4.resolvedTimeLength, a4.commentsEnabled)
    uploadMoment(a1, v1, makeRegistrationInfo(a1, v1), a4.localizations, a4.uploadStore, a4.toastStore, nil, nil, a4.creationSessionId)
end