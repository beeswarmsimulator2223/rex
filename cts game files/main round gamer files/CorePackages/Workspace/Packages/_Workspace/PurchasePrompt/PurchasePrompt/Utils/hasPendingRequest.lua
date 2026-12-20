-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.hasPendingRequest
-- Decompile time: 0.64 ms

local Parent_2 = script.Parent.Parent
local RequestType = require(Parent_2.Enums.RequestType)

return function(a1) -- Line: 5; upvalues: RequestType (val)
    return a1.promptRequest.requestType ~= RequestType.None
end