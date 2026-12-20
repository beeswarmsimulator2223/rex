-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LeaderboardStore.LeaderboardStore.isValidStat
-- Decompile time: 0.50 ms

return function(a1) -- Line: 1; types: a1: userdata
    return a1:IsA("StringValue")
        or a1:IsA("IntValue")
            or a1:IsA("BoolValue")
                or a1:IsA("NumberValue")
                    or a1:IsA("DoubleConstrainedValue") or a1:IsA("IntConstrainedValue")
end