-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Analytics.getAppAttentionStore
-- Decompile time: 0.60 ms

local Parent = (script:FindFirstAncestor("Groups")).Parent
local AppAttention = require(Parent.AppAttention)
local u9 = nil

return function() -- Line: 10; upvalues: u9 (ref), AppAttention (val)
    if u9 == nil then
        u9 = AppAttention.createAppAttentionStore()
    end

    return u9
end