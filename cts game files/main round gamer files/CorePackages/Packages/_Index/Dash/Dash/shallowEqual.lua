-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.shallowEqual
-- Decompile time: 1.11 ms

return function(a1, a2) -- Line: 8
    if a1 == a2 then
        return true
    end

    if typeof(a1) == "table" and typeof(a2) == "table" and #a1 == #a2 then
        if a1 ~= nil and a2 ~= nil then
            for i, j in a1 do
                if a2[i] ~= j then
                    return false
                end
            end

            for k, n in a2 do
                if a1[k] ~= n then
                    return false
                end
            end

            return true
        end

        return false
    end

    return false
end