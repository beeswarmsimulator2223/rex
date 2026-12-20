-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Hooks.useNineDotActivityIndicator
-- Decompile time: 0.91 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Service = require(ChromeShared.Service)

return function(a1, a2) -- Line: 8; upvalues: React (val), Service (val); types: a1: string, a2: boolean
    local v1 = {a1, a2}
    React.useEffect(
        function() -- Line: 9; upvalues: Service (upval), a1 (val), a2 (val)
            Service:setNineDotActivityIndicatorVisible(a1, a2)
            return function() -- Line: 12; upvalues: Service (upval), a1 (upval)
                Service:setNineDotActivityIndicatorVisible(a1, false)
            end
        end,
        v1
    )
end