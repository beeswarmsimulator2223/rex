-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getIconScale
-- Decompile time: 2.10 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local FoundationImages = require(Parent.FoundationImages)
local Images = FoundationImages.Images
local isBuilderIcon = require(Foundation.Utility.isBuilderIcon)
local IconSize = require(Foundation.Enums.IconSize)
local u21 = {}
u21[IconSize.Small] = {Vector2.new(16, 16), (Vector2.new(18, 18))}
u21[IconSize.Medium] = {Vector2.new(28, 28), (Vector2.new(36, 36))}
u21[IconSize.Large] = {Vector2.new(48, 48)}
local u49 = FoundationImages.getResolutionScale()
local u50 = {}
u50.Small = {
    [IconSize.XSmall] = 0.66667,
    [IconSize.Small] = 0.88889,
    [IconSize.Medium] = 1.11111,
    [IconSize.Large] = 1.33333,
}
u50.Medium = {
    [IconSize.XSmall] = 0.45,
    [IconSize.Small] = 0.600003,
    [IconSize.Medium] = 0.749997,
    [IconSize.Large] = 0.9,
}
u50.Large = {
    [IconSize.XSmall] = 0.24545699999999998,
    [IconSize.Small] = 0.327276,
    [IconSize.Medium] = 0.40909500000000004,
    [IconSize.Large] = 0.490905,
}

return function(a1, a2)
    -- Line: 55
    -- upvalues: isBuilderIcon (val), Images (val), u49 (val), IconSize (val), Dash (val), u21 (val), u50 (val)
    -- types: a1: string?
    if a1 and not isBuilderIcon(a1) then
        local v1 = Images[a1]

        if not v1 then
            return nil, 1
        end

        local v2 = Vector2.new(v1.ImageRectSize.X / u49, v1.ImageRectSize.Y / u49)
        local Medium = IconSize.Medium

        if Dash.includes(u21[IconSize.Small], v2) then
            Medium = IconSize.Small
        elseif Dash.includes(u21[IconSize.Medium], v2) then
            Medium = IconSize.Medium
        elseif Dash.includes(u21[IconSize.Large], v2) then
            Medium = IconSize.Large
        end

        return v2, u50[Medium][a2]
    end

    return nil, 1
end