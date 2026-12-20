-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Enums.FailureReason
-- Decompile time: 0.77 ms

local v1 = {
    Invalid = "Invalid",
    InvalidInput = "InvalidInput",
    GiftNotFound = "GiftNotFound",
    Unauthorized = "Unauthorized",
    InternalError = "InternalError",
    InsufficientFunds = "InsufficientFunds",
    GiftingDisabledForUser = "GiftingDisabledForUser",
    ReceiverNotAllowed = "ReceiverNotAllowed",
    AmpRecourseAvailable = "AmpRecourseAvailable",
    ChallengeRequired = "ChallengeRequired",
    InvalidGiftState = "InvalidGiftState",
    GiftExpired = "GiftExpired",
    TooManyRequests = "TooManyRequests",
    AllItemsInvalid = "AllItemsInvalid",
    ItemUnavailable = "ItemUnavailable",
    MaxGiftItemsExceeded = "MaxGiftItemsExceeded",
    EndpointDisabled = "EndpointDisabled",
    DependencyUnavailable = "DependencyUnavailable",
}
local u1 = {}

for k, v in pairs(v1) do
    u1[v] = true
end

function v1.fromValue(a1) -- Line: 49; upvalues: u1 (val); types: a1: string?
    if a1 ~= nil and u1[a1] then
        return a1
    end

    return nil
end

return v1