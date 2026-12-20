-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.ImageSet.getIconSizeUDim2
-- Decompile time: 0.57 ms

local Parent = script.Parent
local IconSize = require(Parent.Enum.IconSize)
local getIconSize = require(Parent.getIconSize)

return function(a1) -- Line: 6; upvalues: IconSize (val), getIconSize (val)
    assert((IconSize.isEnumValue(a1)))

    local v1 = getIconSize(a1)

    return UDim2.fromOffset(v1, v1)
end