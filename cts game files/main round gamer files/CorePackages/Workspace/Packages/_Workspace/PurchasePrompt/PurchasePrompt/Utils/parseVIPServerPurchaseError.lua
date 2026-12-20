-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.parseVIPServerPurchaseError
-- Decompile time: 1.22 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local u9 = {
    [30] = PurchaseError.VIPServerTooManyFreeServersOnGame,
    [31] = PurchaseError.VIPServerTooManyTotalActiveFreeServers,
}

return function(a1) -- Line: 12; upvalues: u9 (val)
    local errors = if type(a1) ~= "table" then nil else a1.errors
    local code = errors and errors[1] and errors[1].code

    return code and u9[code] or a1
end