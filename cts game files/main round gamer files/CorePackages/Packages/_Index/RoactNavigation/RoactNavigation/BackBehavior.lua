-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.BackBehavior
-- Decompile time: 1.59 ms

local NavigationSymbol = require(script.Parent.NavigationSymbol)
local v1 = {
    None = NavigationSymbol("NONE"),
    InitialRoute = NavigationSymbol("INITIAL_ROUTE"),
    Order = NavigationSymbol("ORDER"),
    History = NavigationSymbol("HISTORY"),
}
local v2 = {
    __index = function(a1, a2) -- Line: 24
        error(("%q is not a valid member of BackBehavior"):format((tostring(a2))), 2)
    end,
}

setmetatable(v1, v2)

return v1