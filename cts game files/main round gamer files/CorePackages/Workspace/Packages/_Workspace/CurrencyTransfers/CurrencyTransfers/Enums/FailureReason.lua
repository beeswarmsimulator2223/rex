-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Enums.FailureReason
-- Decompile time: 1.49 ms

local u0 = {
    Invalid = "Invalid",
    InvalidInput = "InvalidInput",
    TransferNotFound = "TransferNotFound",
    Unauthorized = "Unauthorized",
    InternalError = "InternalError",
    TransferDailyLimitExceeded = "TransferDailyLimitExceeded",
    TransferMonthlyLimitExceeded = "TransferMonthlyLimitExceeded",
    InsufficientFunds = "InsufficientFunds",
    UserNotAllowed = "UserNotAllowed",
    TransferExpired = "TransferExpired",
    TooManyRequests = "TooManyRequests",
    TransferAlreadyProcessed = "TransferAlreadyProcessed",
    InvalidTransferState = "InvalidTransferState",
    AmpRecourseAvailable = "AmpRecourseAvailable",
    TransferDisabledForUser = "TransferDisabledForUser",
    ReceiverNotAllowed = "ReceiverNotAllowed",
    ReceiveLimitExceeded = "ReceiveLimitExceeded",
    TransferAmountBelowMinimum = "TransferAmountBelowMinimum",
    TransferAmountExceedsMaximum = "TransferAmountExceedsMaximum",
    TransferAmountExceedsNonSecuredMaximum = "TransferAmountExceedsNonSecuredMaximum",
    NoFreeTransfersRemaining = "NoFreeTransfersRemaining",
}
local u1 = {
    [0] = u0.Invalid,
    u0.InvalidInput,
    u0.TransferNotFound,
    u0.Unauthorized,
    u0.InternalError,
    u0.TransferDailyLimitExceeded,
    u0.TransferMonthlyLimitExceeded,
    u0.InsufficientFunds,
    u0.UserNotAllowed,
    u0.TransferExpired,
    u0.TooManyRequests,
    u0.TransferAlreadyProcessed,
    u0.InvalidTransferState,
    u0.AmpRecourseAvailable,
    u0.TransferDisabledForUser,
    u0.ReceiverNotAllowed,
    u0.TransferAmountBelowMinimum,
    u0.TransferAmountExceedsMaximum,
    u0.TransferAmountExceedsNonSecuredMaximum,
    u0.ReceiveLimitExceeded,
    [21] = u0.NoFreeTransfersRemaining,
}

function u0.fromValue(a1) -- Line: 74; upvalues: u1 (val), u0 (val)
    if a1 == nil then
        return nil
    end

    if type(a1) == "number" then
        return u1[a1]
    end

    if type(a1) == "string" then
        for k, v in pairs(u0) do
            if v == a1 then
                return a1
            end
        end
    end

    return nil
end

return u0