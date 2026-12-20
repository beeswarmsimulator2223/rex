-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Utils.determineAppealsState
-- Decompile time: 1.14 ms

return function(a1) -- Line: 31; types: a1: table
    local v1 = if not a1.beginDate then
        nil
    else
        if a1.beginDate == "" then nil else DateTime.fromIsoDate(a1.beginDate)
    local v2 = if not a1.endDate then
        nil
    else
        if a1.endDate == "" then nil else DateTime.fromIsoDate(a1.endDate)

    if v1 and v2 then
        local acknowledgeable = 1800 < v2.UnixTimestamp - v1.UnixTimestamp
            or a1.acknowledgeable
        return {
            isAppealable = acknowledgeable or a1.onAppeal ~= nil,
            shouldOpenAppealsPortal = acknowledgeable,
        }
    end

    local v3 = {}
    local acknowledgeable_2 = true

    if a1.onAppeal == nil then
        acknowledgeable_2 = a1.acknowledgeable
    end

    v3.isAppealable = acknowledgeable_2
    v3.shouldOpenAppealsPortal = a1.acknowledgeable

    return v3
end