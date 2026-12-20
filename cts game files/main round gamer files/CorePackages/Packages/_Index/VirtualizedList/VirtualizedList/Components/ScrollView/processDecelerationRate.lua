-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Components.ScrollView.processDecelerationRate
-- Decompile time: 0.51 ms

return function(a1) -- Line: 16
    if a1 == "normal" then
        return 0.985
    end

    if a1 == "fast" then
        return 0.9
    end

    return a1
end