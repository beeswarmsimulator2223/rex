-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Set.intersect
-- Decompile time: 0.99 ms

return function(...) -- Line: 2
    local v1
    local v2 = {}
    local v3 = select("#", ...)

    for k, v in pairs((select(1, ...))) do
        v1 = true

        for i = 2, v3 do
            if select(i, ...)[k] == nil then
                v1 = false
                break
            end
        end

        if v1 then
            v2[k] = true
        end
    end

    return v2
end