-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.equalObjects
-- Decompile time: 0.55 ms

return function(...) -- Line: 2
    local v1 = select("#", ...) - 1

    for i = 1, v1 do
        if (select(i, ...)) ~= select(i + 1, ...) then
            return false
        end
    end

    return true
end