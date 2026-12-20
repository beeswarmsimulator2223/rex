-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.normalizeFontFace
-- Decompile time: 0.96 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactIs = require(Parent.ReactIs)

require(Foundation.Components.Types)

return function(a1) -- Line: 12; upvalues: ReactIs (val)
    if typeof(a1) == "table" then
        if ReactIs.isBinding(a1) then
            return a1
        end

        return Font.new(a1.Family, a1.Weight, a1.Style)
    end

    if typeof(a1) ~= "EnumItem" then
        return a1
    end

    if a1 == Enum.Font.Unknown then
        return nil
    end

    return Font.fromEnum(a1)
end