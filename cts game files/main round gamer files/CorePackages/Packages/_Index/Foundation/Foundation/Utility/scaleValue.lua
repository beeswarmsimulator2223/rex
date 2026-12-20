-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.scaleValue
-- Decompile time: 0.77 ms

return function(a1, a2) -- Line: 1; types: a2: number?
    if a2 == nil then
        return a1
    end

    if typeof(a1) == "number" then
        return a1 * a2
    end

    if typeof(a1) == "UDim" then
        return UDim.new(a1.Scale, a1.Offset * a2)
    end

    if typeof(a1) == "UDim2" then
        return UDim2.new(a1.X.Scale, a1.X.Offset * a2, a1.Y.Scale, a1.Y.Offset * a2)
    end

    return a1
end