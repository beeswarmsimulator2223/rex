-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.isPluginSecurity
-- Decompile time: 0.97 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Wrappers = require(Foundation.Utility.Wrappers)

return function() -- Line: 4; upvalues: Wrappers (val)
    local CoreGui = Wrappers.Services.CoreGui
    return (pcall(function() -- Line: 6; upvalues: CoreGui (val)
        CoreGui:GetChildren()
    end))
end