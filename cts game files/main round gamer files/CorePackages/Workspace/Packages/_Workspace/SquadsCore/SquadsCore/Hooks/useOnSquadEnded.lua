-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Hooks.useOnSquadEnded
-- Decompile time: 1.43 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local useCurrentSquadId = require(SquadsCore.Hooks.useCurrentSquadId)
local React = require(Parent.React)
local usePrevious = (require(Parent.RoactUtils)).Hooks.usePrevious

return function(a1)
    -- Line: 9
    -- upvalues: useCurrentSquadId (val), usePrevious (val), React (val)
    -- types: a1: function?
    local u3 = useCurrentSquadId() or ""
    local u7 = usePrevious(u3) or ""
    local v1 = {u3, a1}

    React.useEffect(
        function() -- Line: 12; upvalues: u3 (val), u7 (val), a1 (val)
            if u3 ~= u7 and u7 ~= "" and a1 then
                a1()
            end
        end,
        v1
    )
end