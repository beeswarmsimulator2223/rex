-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Utils.uiScale
-- Decompile time: 0.94 ms

return function(a1) -- Line: 4; types: a1: userdata
    local UIScale
    local v1 = 1
    local Parent = a1

    while Parent ~= nil do
        if Parent:IsA("LayerCollector") then
            break
        end

        UIScale = Parent:FindFirstChildWhichIsA("UIScale")

        if UIScale ~= nil then
            v1 = v1 * UIScale.Scale
        end

        Parent = Parent.Parent
    end

    return v1
end