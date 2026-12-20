-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserRelationshipModals.UserRelationshipModals.Analytics.useUserRelationshipModalAnalytics
-- Decompile time: 1.34 ms

local Parent = (script:FindFirstAncestor("UserRelationshipModals")).Parent
local React = require(Parent.React)
local AnalyticsSetup = require(script.Parent.AnalyticsSetup)

require(script.Parent.RelationshipTypes)

return function(a1, a2, a3) -- Line: 14; upvalues: React (val), AnalyticsSetup (val); types: a2: number, a3: number
    return (React.useMemo(
        function() -- Line: 19; upvalues: AnalyticsSetup (upval), a1 (val), a3 (val)
            return AnalyticsSetup({infoForAllEvents = {relationshipType = a1, targetUserId = a3}})
        end,
        {a1, a2, a3}
    ))
end