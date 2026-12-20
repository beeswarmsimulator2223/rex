-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FilePicker.parseCompressQualitySteps
-- Decompile time: 1.00 ms

return function(a1) -- Line: 5; types: a1: string
    local v1, v2
    local v3 = {}

    for i, j in string.split(a1, ",") do
        v1 = string.match(j, "^%s*(%d+)%s*$")
        v2 = if v1 == nil then nil else tonumber(v1)

        if v2 ~= nil and not (v2 < 1) and not (v2 > 100) then
            if #v3 > 0 and v3[#v3] <= v2 then
                return nil
            end

            table.insert(v3, v2)
            continue
        end

        return nil
    end

    if #v3 <= 6 then
        return v3
    end

    return nil
end