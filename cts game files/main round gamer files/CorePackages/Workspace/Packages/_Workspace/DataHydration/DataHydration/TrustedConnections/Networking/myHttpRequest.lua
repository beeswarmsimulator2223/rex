-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.TrustedConnections.Networking.myHttpRequest
-- Decompile time: 0.77 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local HttpRequest = require(Parent.HttpRequest)

return (HttpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 7; upvalues: HttpRequest (val)
        return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
    end,
    maxRetryCount = game:DefineFastInt("TrustedContactsHttpRetryCount", 3),
}))