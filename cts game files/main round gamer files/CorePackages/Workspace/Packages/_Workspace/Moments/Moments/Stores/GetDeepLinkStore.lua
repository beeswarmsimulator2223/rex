-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetDeepLinkStore
-- Decompile time: 0.61 ms

local createDeepLinkStore = require(script.createDeepLinkStore)
local u4 = nil

return function() -- Line: 6; upvalues: u4 (ref), createDeepLinkStore (val)
    if u4 == nil then
        u4 = createDeepLinkStore()
    end

    return u4
end