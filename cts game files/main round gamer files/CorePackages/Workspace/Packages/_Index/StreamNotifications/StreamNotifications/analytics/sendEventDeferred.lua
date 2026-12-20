-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.analytics.sendEventDeferred
-- Decompile time: 1.56 ms

local Parent = (script:FindFirstAncestor("StreamNotifications")).Parent
local getPlatformTarget = require(Parent.Analytics).getPlatformTarget

return function(a1) -- Line: 5; upvalues: getPlatformTarget (val)
    return function(a1_2, a2, a3)
        -- Line: 6
        -- upvalues: a1 (val), getPlatformTarget (upval)
        -- types: a1_2: string, a2: string, a3: table?
        a1:SendEventDeferred(getPlatformTarget(), a1_2, a2, a3)
    end
end