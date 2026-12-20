-- Script path: game:GetService("CorePackages").Packages._Index.RoactFitComponents.RoactFitComponents.Rect
-- Decompile time: 0.83 ms

return {
    rectangle = function(a1, a2) -- Line: 2
        return {top = a2, bottom = a2, left = a1, right = a1}
    end,
    square = function(a1) -- Line: 10
        return {top = a1, bottom = a1, left = a1, right = a1}
    end,
    quad = function(a1, a2, a3, a4) -- Line: 18
        return {top = a1, bottom = a3, left = a4, right = a2}
    end,
}