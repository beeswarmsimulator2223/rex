-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LuauHeap.formatHeapComparisonValue
-- Decompile time: 1.07 ms

local CorePackages = game:GetService("CorePackages")
require(CorePackages.Packages.Foundation)

return function(a1, a2, a3) -- Line: 5; types: a1: number, a2: number?
    if a2 ~= nil and a1 ~= a2 then
        return string.format("%d <font color=\"#%s\">(%s%d)</font>", a1, (if not (a1 < a2) then a3.Color.System.Alert else a3.Color.System.Success).Color3:ToHex(), if not (a1 < a2) then "+" else "", a1 - a2)
    end

    return string.format("%.0f", a1)
end