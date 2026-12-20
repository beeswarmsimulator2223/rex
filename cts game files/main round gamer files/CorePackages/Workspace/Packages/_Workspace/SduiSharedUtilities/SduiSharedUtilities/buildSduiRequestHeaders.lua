-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.buildSduiRequestHeaders
-- Decompile time: 1.10 ms

local Parent = (script:FindFirstAncestor("SduiSharedUtilities")).Parent
local MrRouterHeaders = require(Parent.Http).MrRouterHeaders

return function(a1, a2) -- Line: 9; upvalues: MrRouterHeaders (val); types: a1: string, a2: string?
    local v1 = {Accept = a1}

    if a2 ~= nil then
        v1["Content-Type"] = a2
    end

    return MrRouterHeaders.injectMrRouterHeaders(v1)
end