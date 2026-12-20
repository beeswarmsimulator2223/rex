-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.readAQSummaryNumber
-- Decompile time: 1.04 ms

return function(a1, a2, a3, a4, a5) -- Line: 6; types: a1: table, a2: string, a3: string, a4: number?, a5: number?
    local v1 = tonumber(a1[a2])

    if v1 == nil or v1 ~= v1 then
        error((("%*: %* is not a number: %*"):format(a3, a2, (tostring(a1[a2])))))
    end

    if a4 == nil then
        if a5 ~= nil and a5 < v1 then
            error((("%*: %* is outside [%*, %*]: %*"):format(a3, a2, a4, a5, (tostring(a1[a2])))))
        end
    elseif v1 < a4 or a5 ~= nil and a5 < v1 then
        error((("%*: %* is outside [%*, %*]: %*"):format(a3, a2, a4, a5, (tostring(a1[a2])))))
    end

    return v1
end