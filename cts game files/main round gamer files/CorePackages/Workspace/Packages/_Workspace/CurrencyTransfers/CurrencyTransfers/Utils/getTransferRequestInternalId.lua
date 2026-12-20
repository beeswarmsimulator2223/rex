-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Utils.getTransferRequestInternalId
-- Decompile time: 0.70 ms

return function(a1) -- Line: 6; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        if #a1 >= 4 and string.lower((string.sub(a1, 1, 4))) == "rxt-" then
            return (string.sub(a1, 5))
        end

        return a1
    end

    return ""
end