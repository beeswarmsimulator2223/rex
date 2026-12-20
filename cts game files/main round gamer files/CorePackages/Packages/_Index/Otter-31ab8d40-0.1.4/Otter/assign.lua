-- Script path: game:GetService("CorePackages").Packages._Index["Otter-31ab8d40-0.1.4"].Otter.assign
-- Decompile time: 0.81 ms

return function(a1, ...) -- Line: 1
    for i = 1, (select("#", ...)) do
        for k, v in pairs((select(i, ...))) do
            a1[k] = v
        end
    end

    return a1
end