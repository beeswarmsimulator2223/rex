-- Script path: game:GetService("CorePackages").Packages._Index.InlineLayout.InlineLayout.Utils.getFontFace
-- Decompile time: 0.33 ms

return function(a1) -- Line: 9; types: a1: table?
    local Font_2 = a1 and a1.Font

    if typeof(Font_2) == "EnumItem" and Font_2:IsA("Font") then
        return Font.fromEnum(Font_2)
    end

    return Font_2
end