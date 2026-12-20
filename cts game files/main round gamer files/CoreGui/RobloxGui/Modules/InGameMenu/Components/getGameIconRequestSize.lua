-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.getGameIconRequestSize
-- Decompile time: 0.86 ms

local CorePackages = game:GetService("CorePackages")
local ArgCheck = require(CorePackages.Workspace.Packages.ArgCheck)
local u10 = {50, 128, 150, 256, 512}

return function(a1) -- Line: 15; upvalues: ArgCheck (val), u10 (val)
    ArgCheck.isNonNegativeNumber(a1, "Game Icon Size")

    local v1 = #u10

    for i, v in ipairs(u10) do
        if a1 <= v then
            return v
        end
    end

    return u10[v1]
end