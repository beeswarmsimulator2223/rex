-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Following.FollowingStore
-- Decompile time: 0.71 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local u16 = (require(Parent.Signals)).createComputed((require(script.Parent.createFollowingStore)))

return {
    get = function() -- Line: 11; upvalues: u16 (val)
        return u16(false)
    end,
}