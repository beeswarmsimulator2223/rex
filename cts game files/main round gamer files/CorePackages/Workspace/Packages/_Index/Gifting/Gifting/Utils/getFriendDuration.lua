-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Utils.getFriendDuration
-- Decompile time: 0.98 ms

return function(a1, a2) -- Line: 28; types: a1: table?, a2: number
    if not a1 then
        return nil
    end

    local v1 = math.floor(
        (a2
            - (os.time({
                hour = 0,
                min = 0,
                sec = 0,
                year = a1.year,
                month = a1.month,
                day = a1.day,
            })))
            / 86400
    )

    if v1 < 1 then
        return {value = 0, unit = "days"}
    end

    local v2 = os.date("!*t", a2)
    local v3 = (v2.year - a1.year) * 12 + (v2.month - a1.month)

    if v2.day < a1.day then
        v3 = v3 - 1
    end

    if v3 >= 12 then
        return {unit = "years", value = math.floor(v3 / 12)}
    end

    if v3 >= 1 then
        return {unit = "months", value = v3}
    end

    return {unit = "days", value = v1}
end