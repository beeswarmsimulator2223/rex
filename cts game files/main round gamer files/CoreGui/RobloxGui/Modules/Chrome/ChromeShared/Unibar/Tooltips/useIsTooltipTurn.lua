-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Unibar.Tooltips.useIsTooltipTurn
-- Decompile time: 0.53 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local TooltipContext = require(script.Parent.TooltipContext)

require(script.Parent.TooltipProvider)

function useIsTooltipTurn(a1) -- Line: 9; upvalues: React (val), TooltipContext (val); types: a1: string
    local v1 = React.useContext(TooltipContext)
    return v1 and v1.isCurrentTooltip(a1)
end

return useIsTooltipTurn