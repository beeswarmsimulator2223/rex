-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Enums.TransferStatus
-- Decompile time: 1.15 ms

local u0 = {
    Initiated = "Initiated",
    Pending = "Pending",
    Cancelled = "Cancelled",
    Failed = "Failed",
    Completed = "Completed",
}
local u1 = {
    [0] = u0.Initiated,
    u0.Pending,
    u0.Cancelled,
    u0.Failed,
    u0.Completed,
}

function u0.fromValue(a1) -- Line: 21; upvalues: u1 (val), u0 (val)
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