-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Hooks.useIsRobloxSubscriberBinding
-- Decompile time: 1.45 ms

local Parent = script:FindFirstAncestor("UserProfiles").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local createIsRobloxSubscriberGetter = require(script.Parent.createIsRobloxSubscriberGetter)

return function(a1)
    -- Line: 10
    -- upvalues: React (val), createIsRobloxSubscriberGetter (val), SignalsReact (val)
    -- types: a1: string?
    return SignalsReact.useSignalBinding(
        (React.useMemo(
            function() -- Line: 11; upvalues: createIsRobloxSubscriberGetter (upval), a1 (val)
                return createIsRobloxSubscriberGetter(a1)
            end,
            {a1}
        ))
    )
end