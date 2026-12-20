-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Localization.transferLocaleFormat
-- Decompile time: 1.30 ms

return {
    substituteAmount = function(a1, a2) -- Line: 5; types: a1: string, a2: string
        return (string.gsub(a1, "{amount}", (tostring(a2))))
    end,
    substituteReceiverNotAllowed = function(a1, a2) -- Line: 10; types: a1: string, a2: string
        local v1 = tostring(a2)
        return (string.gsub(string.gsub(a1, "{userName}", v1), "{username}", v1))
    end,
    substituteUsername = function(a1, a2) -- Line: 17; types: a1: string, a2: string
        return (string.gsub(a1, "{username}", (tostring(a2))))
    end,
    substituteMinAmount = function(a1, a2) -- Line: 22; types: a1: string, a2: string
        return (string.gsub(a1, "{minAmount}", (tostring(a2))))
    end,
    substituteMaxAmount = function(a1, a2) -- Line: 27; types: a1: string, a2: string
        return (string.gsub(a1, "{maxAmount}", (tostring(a2))))
    end,
}