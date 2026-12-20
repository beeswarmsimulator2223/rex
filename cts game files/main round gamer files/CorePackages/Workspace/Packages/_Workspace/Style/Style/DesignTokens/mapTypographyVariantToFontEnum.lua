-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Style.Style.DesignTokens.mapTypographyVariantToFontEnum
-- Decompile time: 0.78 ms

local u0 = {
    Black = Enum.Font.GothamBlack,
    Bold = Enum.Font.GothamBold,
    Medium = Enum.Font.GothamMedium,
    Book = Enum.Font.Gotham,
}
return function(a1) -- Line: 55; upvalues: u0 (val); types: a1: table
    if a1.Font then
        return a1.Font
    end

    if a1.FontWeight then
        return u0[a1.FontWeight] or u0.Book
    end

    return u0.Book
end