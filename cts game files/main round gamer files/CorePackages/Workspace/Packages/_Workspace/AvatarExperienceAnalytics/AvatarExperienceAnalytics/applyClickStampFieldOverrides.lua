-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.applyClickStampFieldOverrides
-- Decompile time: 1.10 ms

local UnifiedEventLogConstants = require(script.Parent.UnifiedEventLogConstants)
return function(a1, a2) -- Line: 3; upvalues: UnifiedEventLogConstants (val); types: a1: table, a2: table
    if a2[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "selectedItemIndex"] ~= nil then
        a1.selectedItemIndex = nil
    end

    if a2[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "keyword"] ~= nil then
        a1.keyword = nil
    end

    return a1
end