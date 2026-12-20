-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.classifyAdCampaignFailure
-- Decompile time: 1.86 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local ErrorCodes = require(script.Parent.Acp.AcpProtocol).ErrorCodes

require(script.Parent.Types.store)

local FFlagBuildAdsFundedNotCreatedError = (require(Parent.SharedFlags)).FFlagBuildAdsFundedNotCreatedError
local u23 = {
    [ErrorCodes.InsufficientFunds] = "payment_required",
    [ErrorCodes.Forbidden] = "ineligible",
    [ErrorCodes.MissingThumbnail] = "missing_thumbnail",
}

if FFlagBuildAdsFundedNotCreatedError then
    u23[ErrorCodes.AdCreditFundedNotCreated] = "funded_not_created"
end

return function(a1) -- Line: 17; upvalues: u23 (val)
    local responseCode_2 = if type(a1) ~= "table" then
        nil
    else
        if type(a1.responseCode) ~= "number" then nil else a1.responseCode
    local errorMessage_2 = if type(a1) ~= "table" then
        tostring(a1)
    else
        if type(a1.errorMessage) ~= "string" then tostring(a1) else a1.errorMessage

    return {
        kind = not (responseCode_2 == nil) and u23[responseCode_2] or "unknown",
        code = responseCode_2,
        message = errorMessage_2,
    }
end