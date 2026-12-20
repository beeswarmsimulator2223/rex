-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.FriendsRequests.UnseenRequestsStore
-- Decompile time: 0.81 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local u16 = (require(Parent.Signals)).createComputed((require(script.Parent.createUnseenRequestsStore)))

return {
    get = function() -- Line: 11; upvalues: u16 (val)
        return u16(false)
    end,
}