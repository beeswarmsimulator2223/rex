-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsStore.reportUnavailableFeedItem
-- Decompile time: 1.00 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local MomentsCommon = require(Parent.MomentsCommon)
local MomentsTypes = require(Parent.MomentsTypes)
local Analytics = MomentsCommon.Analytics
local MomentStatus = MomentsTypes.Enums.MomentStatus

return function(a1, a2) -- Line: 24; upvalues: MomentStatus (val), Analytics (val); types: a2: string
    if a1.status == MomentStatus.Deleted then
        Analytics.reportMomentsFeedItemFiltered("deleted", a2)
        return
    end

    if a1.isModerated == true then
        Analytics.reportMomentsFeedItemFiltered("moderated", a2)
    end
end