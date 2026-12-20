-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Style.Validator.validateFontFace
-- Decompile time: 0.24 ms

return function(a1) -- Line: 5
    if typeof(a1) == "Font" then
        return true
    end

    return false, (("expected Font, got %*"):format(a1))
end