-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Networking.myHttpRequest
-- Decompile time: 1.00 ms

local Parent = (script:FindFirstAncestor("TrustedContacts")).Parent
local httpRequest = require(Parent.LuaSocialLibrariesDeps).httpRequest

return (httpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 8; upvalues: httpRequest (val)
        return httpRequest.requestFunctions.RequestInternal(a1, a2, a3)
    end,
    maxRetryCount = game:DefineFastInt("TrustedContactsHttpRetryCount", 3),
}))