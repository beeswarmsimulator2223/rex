-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.makeRecommendationAttribution
-- Decompile time: 3.85 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.MomentsTypes)
require(Moments.Components.Feed.FeedTypes)

local function getContentType(a1) -- Line: 27
    if a1.postAsset ~= nil and a1.postAsset.isAvatar == true then
        return "Avatar"
    end

    if a1.metadata.isMomentScene then
        return "Avatar"
    end

    if a1.entityType == "edpVideo" then
        return "GamePreviewVideo"
    end

    if a1.metadata.partnerUploadType == "influencer" then
        return "DynamicUpload"
    end

    if a1.metadata.captureType == Enum.CaptureType.Screenshot then
        return "Static"
    end

    return "Dynamic"
end

return function(a1, a2, a3) -- Line: 43
    if a1 == nil then
        return nil
    end

    local feedItemId = a1.feedItemId

    if feedItemId ~= nil and feedItemId ~= "" then
        local v1 = {itemId = feedItemId, tracingId = a1.tracingId}
        v1.contentType = a3
            or (if a2 == nil then
                nil
            else
                if a2.postAsset == nil then
                    if not a2.metadata.isMomentScene then
                        if a2.entityType ~= "edpVideo" then
                            if a2.metadata.partnerUploadType ~= "influencer" then
                                if a2.metadata.captureType ~= Enum.CaptureType.Screenshot then
                                    "Dynamic"
                                else
                                    "Static"
                            else
                                "DynamicUpload"
                        else
                            "GamePreviewVideo"
                    else
                        "Avatar"
                else
                    if a2.postAsset.isAvatar == true then
                        "Avatar"
                    else
                        if not a2.metadata.isMomentScene then
                            if a2.entityType ~= "edpVideo" then
                                if a2.metadata.partnerUploadType ~= "influencer" then
                                    if a2.metadata.captureType
                                        ~= Enum.CaptureType.Screenshot then
                                        "Dynamic"
                                    else
                                        "Static"
                                else
                                    "DynamicUpload"
                            else
                                "GamePreviewVideo"
                        else
                            "Avatar")

        return v1
    end

    return nil
end