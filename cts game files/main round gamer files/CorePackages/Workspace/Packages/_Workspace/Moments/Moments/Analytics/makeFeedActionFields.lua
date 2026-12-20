-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.makeFeedActionFields
-- Decompile time: 1.06 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local MomentsCommon = require(Parent.MomentsCommon)

return function(a1, a2, a3, a4)
    -- Line: 31
    -- upvalues: MomentsCommon (val)
    -- types: a1: string, a2: string?, a3: string?, a4: string?
    if a2 ~= nil and a2 ~= "" then
        return {momentId = a1, feedItemId = a2, feedSessionId = a3 or ""}
    end

    local v1 = {action = a4}
    MomentsCommon.Analytics.reportMomentSkip("feed_action", if a2 ~= nil then "empty" else "nil", v1)

    return nil
end