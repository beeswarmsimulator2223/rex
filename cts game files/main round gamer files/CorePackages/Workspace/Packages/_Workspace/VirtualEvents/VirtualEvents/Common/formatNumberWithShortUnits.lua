-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.formatNumberWithShortUnits
-- Decompile time: 11.37 ms

return function(a1) -- Line: 30; types: a1: number
    local v1
    local v2 = math.abs(a1)
    local v3, v4 = (if v2 >= 1000000000 then ("%.0fB"):format((math.floor(a1 / 1000000000))) else if not (v2 >= 1000000) then if not (v2 >= 1000) then tostring(a1) else if not (v2 >= 100000) then ("%.1fK"):format(a1 / 1000) else ("%.0fK"):format((math.floor(a1 / 1000))) else if not (v2 >= 100000000) then ("%.1fM"):format(a1 / 1000000) else ("%.0fM"):format((math.floor(a1 / 1000000)))):match("(%d+)%.0(%w+)")

    if v3 and v4 then
        v1 = v3 .. v4
    end

    return v1
end