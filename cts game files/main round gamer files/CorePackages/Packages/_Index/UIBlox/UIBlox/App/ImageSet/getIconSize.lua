-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.ImageSet.getIconSize
-- Decompile time: 1.06 ms

local Parent_3 = script.Parent
local Parent_2 = Parent_3.Parent.Parent

require(Parent_2.App.Style.StyleTypes)

local IconSize = require(Parent_3.Enum.IconSize)
local u13 = {
    [IconSize.Small] = 16,
    [IconSize.Medium] = 36,
    [IconSize.Large] = 48,
    [IconSize.XLarge] = 96,
    [IconSize.XXLarge] = 192,
}

return function(a1, a2) -- Line: 17; upvalues: IconSize (val), u13 (val); types: a1: number
    assert((IconSize.isEnumValue(a1)))

    if a2 ~= nil and a2.Tokens ~= nil then
        if a1 == IconSize.Small then
            return a2.Tokens.Size.Size_400
        end

        if a1 == IconSize.Medium then
            return a2.Tokens.Size.Size_900
        end

        if a1 == IconSize.Large then
            return a2.Tokens.Size.Size_1200
        end

        if a1 == IconSize.XLarge then
            return a2.Tokens.Size.Size_2400
        end

        if a1 == IconSize.XXLarge then
            return 192
        end

        return nil
    end

    return u13[a1]
end