-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Upload.completeMomentUpload
-- Decompile time: 1.13 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local MomentsCommon = require(Parent.MomentsCommon)
local Logger = require(MomentsCreation.Logger)

return function(a1, a2) -- Line: 37; upvalues: MomentsCommon (val), Logger (val); types: a1: number, a2: table
    a2.uploadStore.setSuccess(a1)
    MomentsCommon.Analytics.reportMomentsCreationStep("upload", "success")

    local feedStore = a2.feedStore

    if feedStore then
        feedStore.prependItem({assetId = a1})
    end

    local myCreationsStore = a2.myCreationsStore

    if myCreationsStore then
        myCreationsStore.prependItem({assetId = a1})
        myCreationsStore.invalidateCount()
    end

    a2.onPostedToFeed()
    Logger:debug("event=completion assetId={} MomentsUseBackendPostStatusNotification={} localSuccessToast={}", tostring(a1), tostring(true), "suppressed")
end