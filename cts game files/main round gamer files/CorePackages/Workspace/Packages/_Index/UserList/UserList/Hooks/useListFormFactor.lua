-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Hooks.useListFormFactor
-- Decompile time: 0.49 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

require(UserList.Common.Enums)

return function() -- Line: 11; upvalues: useSelector (val)
    return {
        formFactor = useSelector(function(a1) -- Line: 12
            return a1.FormFactor
        end),
    }
end