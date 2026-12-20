-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Autocomplete.SortingCallbacks.sortCommandResultsCallback
-- Decompile time: 0.57 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local List = require(Parent.llama).List

return function(a1) -- Line: 5; upvalues: List (val)
    return List.sort(a1)
end