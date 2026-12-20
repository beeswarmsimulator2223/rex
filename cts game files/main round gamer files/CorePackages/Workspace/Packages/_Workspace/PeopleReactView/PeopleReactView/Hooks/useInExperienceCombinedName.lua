-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Hooks.useInExperienceCombinedName
-- Decompile time: 1.69 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useGetPeopleService = require(PeopleReactView.Hooks.useGetPeopleService)

return function(a1, a2)
    -- Line: 9
    -- upvalues: useGetPeopleService (val), React (val), SignalsReact (val)
    -- types: a1: number, a2: string
    local PeopleListStore = useGetPeopleService("PeopleListStore")
    local v1 = {a1}

    return (SignalsReact.useSignalBinding(
        (React.useMemo(
            function() -- Line: 12; upvalues: PeopleListStore (val), a1 (val)
                return PeopleListStore.getProfile(a1)
            end,
            v1
        ))
    )):map(function(a1) -- Line: 18; upvalues: a2 (val)
        if a1 and 0 < (string.len(a1)) then
            return a1
        end

        return a2
    end)
end