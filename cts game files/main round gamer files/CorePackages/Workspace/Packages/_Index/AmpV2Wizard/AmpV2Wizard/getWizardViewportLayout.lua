-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.getWizardViewportLayout
-- Decompile time: 3.33 ms

return function(a1, a2, a3) -- Line: 7; types: a1: userdata, a2: userdata, a3: table
    local v1 = a2.Min + Vector2.new(a3.left, a3.top)
    local v2 = a2.Max - Vector2.new(a3.right, a3.bottom)
    local v3 = a1.Max - a1.Min
    local v4 = math.clamp(v1.X - a1.Min.X, 0, v3.X)
    local v5 = math.clamp(v1.Y - a1.Min.Y, 0, v3.Y)
    local v6 = math.clamp(a1.Max.X - v2.X, 0, v3.X - v4)
    local v7 = math.clamp(a1.Max.Y - v2.Y, 0, v3.Y - v5)
    local v8 = if not (a1.Min.X <= v1.X) then
        0
    else
        math.max(0, a1.Min.X - a2.Min.X)
    local v9 = if not (a1.Min.Y <= v1.Y) then
        0
    else
        math.max(0, a1.Min.Y - a2.Min.Y)
    local v10 = if not (v2.X <= a1.Max.X) then
        0
    else
        math.max(0, a2.Max.X - a1.Max.X)
    local v11 = if not (v2.Y <= a1.Max.Y) then
        0
    else
        math.max(0, a2.Max.Y - a1.Max.Y)

    return {
        contentPosition = UDim2.fromOffset(v4, v5),
        contentSize = UDim2.new(1, -v4 - v6, 1, -v5 - v7),
        backgroundPosition = UDim2.fromOffset(-v8, -v9),
        backgroundSize = UDim2.new(1, v8 + v10, 1, v9 + v11),
    }
end