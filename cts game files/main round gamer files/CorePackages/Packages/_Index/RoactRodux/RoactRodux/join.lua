-- Script path: game:GetService("CorePackages").Packages._Index.RoactRodux.RoactRodux.join
-- Decompile time: 0.58 ms

return function(...) -- Line: 1
    local v1
    local v2 = {}

    for i = 1, (select("#", ...)) do
        v1 = select(i, ...)

        if v1 ~= nil then
            for k, v in pairs(v1) do
                v2[k] = v
            end
        end
    end

    return v2
end