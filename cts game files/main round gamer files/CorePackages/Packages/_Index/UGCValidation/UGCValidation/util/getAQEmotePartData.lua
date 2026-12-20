-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getAQEmotePartData
-- Decompile time: 0.54 ms

return function(a1) -- Line: 4; types: a1: table?
    if not a1 then
        return nil
    end

    for k, v in pairs(a1) do
        if k ~= "measurement_score" and type(v) == "table" then
            return v
        end
    end

    return nil
end