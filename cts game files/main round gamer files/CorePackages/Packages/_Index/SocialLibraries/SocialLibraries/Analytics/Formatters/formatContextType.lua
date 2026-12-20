-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Analytics.Formatters.formatContextType
-- Decompile time: 0.46 ms

local Parent_3 = script.Parent.Parent.Parent
local ContextTypes = require(Parent_3.Analytics.Enums).ContextTypes

return function(a1) -- Line: 6; upvalues: ContextTypes (val)
    if a1 == nil then
        return nil
    end

    return ContextTypes[a1.rawValue()].rawValue()
end