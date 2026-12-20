-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Hooks.useGetPeopleService
-- Decompile time: 0.71 ms

local Parent = script:FindFirstAncestor("PeopleReactView").Parent
local React = require(Parent.React)
local PeopleService = require(Parent.PeopleService)

return function(a1) -- Line: 7; upvalues: React (val), PeopleService (val); types: a1: string
    return (React.useMemo(
        function() -- Line: 8; upvalues: PeopleService (upval), a1 (val)
            return PeopleService.getService(a1)
        end,
        {}
    ))
end