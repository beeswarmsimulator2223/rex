-- Script path: game:GetService("CorePackages").Packages._Index.FocusNavigation.FocusNavigation.isValidFocusTarget
-- Decompile time: 0.59 ms

return function(a1) -- Line: 1; types: a1: userdata?
    if not a1 then
        return false, "`nil` value provided to isValidFocusTarget"
    end

    if not a1:IsA("GuiBase2d") then
        return false,
            string.format("provided Instance is of class %s, which is not a GuiBase2d", a1.ClassName)
    end

    if not a1:FindFirstAncestorWhichIsA("LayerCollector") then
        return false, "provided Instance is not a descendant of a LayerCollector like a ScreenGui or SurfaceGui"
    end

    if not a1:FindFirstAncestorWhichIsA("BasePlayerGui") then
        return false, "provided Instance is not a descendant of a BasePlayerGui like PlayerGui or CoreGui"
    end

    return true
end