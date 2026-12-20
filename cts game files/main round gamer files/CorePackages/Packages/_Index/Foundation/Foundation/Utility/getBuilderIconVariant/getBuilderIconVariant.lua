-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getBuilderIconVariant.getBuilderIconVariant
-- Decompile time: 1.00 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local isBuilderIcon = require(Foundation.Utility.isBuilderIcon)

return function(a1) -- Line: 8; upvalues: isBuilderIcon (val), BuilderIcons (val); types: a1: userdata
    if not pcall(function() -- Line: 9; upvalues: a1 (val)
            return a1.Text
        end)
        or not isBuilderIcon(a1.Text) then
        return nil
    end

    if a1.FontFace.Weight == Enum.FontWeight.Bold then
        return BuilderIcons.IconVariant.Filled
    end

    return BuilderIcons.IconVariant.Regular
end