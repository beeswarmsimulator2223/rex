-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Utils.isPeekViewStateFullyOpen
-- Decompile time: 0.87 ms

local Parent = (script:FindFirstAncestor("ProfilePlatform")).Parent
local PeekViewState = require(Parent.PeekView).PeekViewState

return function(a1) -- Line: 7; upvalues: PeekViewState (val)
    local v1 = true

    if a1 ~= PeekViewState.Full then
        v1 = a1 == PeekViewState.Extended
    end

    return v1
end