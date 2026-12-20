-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.CreatorCreditSheet.getHoursUntilReset
-- Decompile time: 0.82 ms

return function(a1, a2) -- Line: 3; types: a1: string, a2: number?
    local v1 = DateTime.fromIsoDate(a1)

    if v1 == nil then
        return nil
    end

    return (math.max(0, (math.ceil((v1.UnixTimestamp - (a2 or DateTime.now().UnixTimestamp)) / 3600))))
end