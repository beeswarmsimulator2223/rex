-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Responsive.Responsive.CommonConfigs.StandardBreakpoints
-- Decompile time: 59.37 ms

local v1 = {
    XSmall = "XSmall",
    Small = "Small",
    Medium = "Medium",
    Large = "Large",
    XLarge = "XLarge",
    X2Large = "X2Large",
    Landscape = "Landscape",
    Portrait = "Portrait",
}
local u1 = {}
u1[v1.XSmall] = {minWidth = 320, maxWidth = 360, Key = v1.XSmall, size = v1.XSmall}
u1[v1.Small] = {minWidth = 361, maxWidth = 600, Key = v1.Small, size = v1.Small}
u1[v1.Medium] = {minWidth = 601, maxWidth = 1140, Key = v1.Medium, size = v1.Medium}
u1[v1.Large] = {minWidth = 1141, maxWidth = 1520, Key = v1.Large, size = v1.Large}
u1[v1.XLarge] = {minWidth = 1521, maxWidth = 1920, Key = v1.XLarge, size = v1.XLarge}
u1[v1.X2Large] = {minWidth = 1920, maxWidth = 4096, Key = v1.X2Large, size = v1.X2Large}
local v2 = {}
v2[v1.XSmall] = {maxWidth = 360, Key = v1.XSmall, size = v1.XSmall}
v2[v1.Small] = {maxWidth = 600, Key = v1.Small, size = v1.Small}
v2[v1.Medium] = {maxWidth = 1140, Key = v1.Medium, size = v1.Medium}
v2[v1.Large] = {maxWidth = 1520, Key = v1.Large, size = v1.Large}
v2[v1.XLarge] = {maxWidth = 1920, Key = v1.XLarge, size = v1.XLarge}
v2[v1.X2Large] = {maxWidth = 4096, Key = v1.X2Large, size = v1.X2Large}
local u51 = {}
u51[v1.XSmall] = {minHeight = 320, maxHeight = 360, Key = v1.XSmall, size = v1.XSmall}
u51[v1.Small] = {minHeight = 361, maxHeight = 600, Key = v1.Small, size = v1.Small}
u51[v1.Medium] = {minHeight = 601, maxHeight = 1140, Key = v1.Medium, size = v1.Medium}
u51[v1.Large] = {minHeight = 1141, maxHeight = 1520, Key = v1.Large, size = v1.Large}
u51[v1.XLarge] = {minHeight = 1521, maxHeight = 1920, Key = v1.XLarge, size = v1.XLarge}
u51[v1.X2Large] = {minHeight = 1920, maxHeight = 4096, Key = v1.X2Large, size = v1.X2Large}
local v3 = {}
v3[v1.XSmall] = {maxHeight = 360, Key = v1.XSmall, size = v1.XSmall}
v3[v1.Small] = {maxHeight = 600, Key = v1.Small, size = v1.Small}
v3[v1.Medium] = {maxHeight = 1140, Key = v1.Medium, size = v1.Medium}
v3[v1.Large] = {maxHeight = 1520, Key = v1.Large, size = v1.Large}
v3[v1.XLarge] = {maxHeight = 1920, Key = v1.XLarge, size = v1.XLarge}
v3[v1.X2Large] = {maxHeight = 4096, Key = v1.X2Large, size = v1.X2Large}
local v4 = {{minRatio = 1, Key = v1.Landscape}, {minRatio = 0, Key = v1.Portrait}}
local v5 = {
    v2[v1.XSmall],
    v2[v1.Small],
    v2[v1.Medium],
    v2[v1.Large],
    v2[v1.XLarge],
    v2[v1.X2Large],
}
local v6 = {
    v3[v1.XSmall],
    v3[v1.Small],
    v3[v1.Medium],
    v3[v1.Large],
    v3[v1.XLarge],
    v3[v1.X2Large],
}
local v7 = {}

for i, j in v5 do
    v7[j.Key] = i
end

return {
    Enum = v1,
    sizes = v2,
    sizesMinMax = u1,
    sizesY = v3,
    sizesMinMaxY = u51,
    rules = {default = v5, Y = v6, Orientation = v4},
    keyIndex = v7,
    getMinWidthFor = function(a1) -- Line: 86; upvalues: u1 (val)
        local v1 = u1[a1]

        if v1 == nil then
            return 0
        end

        return v1.minWidth
    end,
    getMinHeightFor = function(a1) -- Line: 93; upvalues: u51 (val)
        local v1 = u51[a1]

        if v1 == nil then
            return 0
        end

        return v1.minHeight
    end,
}