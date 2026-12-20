-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Hooks.useIsRobloxSubscriber
-- Decompile time: 2.83 ms

local Parent = script:FindFirstAncestor("UserProfiles").Parent
local React = require(Parent.React)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local createIsRobloxSubscriberGetter = require(script.Parent.createIsRobloxSubscriberGetter)

return function(a1)
    -- Line: 10
    -- upvalues: React (val), createIsRobloxSubscriberGetter (val), useSignalState (val)
    -- types: a1: string?
    return (useSignalState(
        (React.useMemo(
            function() -- Line: 11; upvalues: createIsRobloxSubscriberGetter (upval), a1 (val)
                return createIsRobloxSubscriberGetter(a1)
            end,
            {a1}
        ))
    ))
end