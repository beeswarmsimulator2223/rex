-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.TestHelpers.mockStore
-- Decompile time: 0.44 ms

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local Rodux = require(PYMKCarousel.dependencies).Rodux

return function(a1, a2) -- Line: 6; upvalues: Rodux (val)
    return Rodux.Store.new(
        a2
            or function(a1) -- Line: 7
                return a1
            end,
        a1 or {},
        {Rodux.thunkMiddleware}
    )
end