-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Analytics.useTCAnalytics
-- Decompile time: 0.94 ms

local Parent = (script:FindFirstAncestor("TrustedContacts")).Parent
local React = require(Parent.React)
local AnalyticsSetup = require(script.Parent.AnalyticsSetup)

return function(a1) -- Line: 12; upvalues: React (val), AnalyticsSetup (val); types: a1: table?
    return (React.useMemo(
        function() -- Line: 13; upvalues: AnalyticsSetup (upval), a1 (val)
            return AnalyticsSetup({infoForAllEvents = a1})
        end,
        {a1}
    ))
end