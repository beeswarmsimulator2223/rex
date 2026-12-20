-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.equalObjects
-- Decompile time: 0.57 ms

return function(...) -- Line: 2
    local v1 = select(1, ...)

    for i = 2, (select("#", ...)) do
        if v1 ~= select(i, ...) then
            return false
        end
    end

    return true
end