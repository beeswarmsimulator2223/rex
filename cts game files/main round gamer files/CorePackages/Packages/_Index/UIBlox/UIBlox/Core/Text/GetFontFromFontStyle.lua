-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Text.GetFontFromFontStyle
-- Decompile time: 0.83 ms

local Parent = script.Parent.Parent.Parent
require(Parent.Core.Style.Validator.validateFontInfo)
require(Parent.App.Style.StyleTypes)

return function(a1) -- Line: 9
    return a1.FontFace or a1.Font
end