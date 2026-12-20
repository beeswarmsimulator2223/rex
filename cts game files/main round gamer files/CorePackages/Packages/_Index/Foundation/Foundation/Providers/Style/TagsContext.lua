-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Style.TagsContext
-- Decompile time: 0.71 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Logger = require(Foundation.Utility.Logger)

return ((require(Parent.React)).createContext(function() -- Line: 10; upvalues: Logger (val)
    Logger:warning("No Style Provider found")
    return ""
end))