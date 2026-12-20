-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.ActionCreator
-- Decompile time: 1.13 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local Cryo = require(Parent.Cryo)

return function(a1, a2) -- Line: 5; upvalues: Cryo (val); types: a1: string, a2: function
    return function(...) -- Line: 9; upvalues: a1 (val), a2 (val), Cryo (upval)
        return (Cryo.Dictionary.union(
            a2(...),
            {type = a1}
        ))
    end
end