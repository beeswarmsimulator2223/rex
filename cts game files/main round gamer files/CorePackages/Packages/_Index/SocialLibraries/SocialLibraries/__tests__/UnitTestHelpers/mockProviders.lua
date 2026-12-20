-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.__tests__.UnitTestHelpers.mockProviders
-- Decompile time: 1.32 ms

local Packages = script:FindFirstAncestor("Packages")
local RoactRodux = require(Packages.Dev.RoactRodux)
local dependencies = require(script.Parent.Parent.Parent.dependencies)
local Roact = dependencies.Roact
local Rodux = dependencies.Rodux
local mockStyle = require(script.Parent.mockStyle)
local mockNavigation = require(script.Parent.mockNavigation)
local new = Rodux.Store.new
local v1 = {Rodux.thunkMiddleware}
local u34 = new(
    function() -- Line: 10
        return {}
    end,
    {},
    v1
)

return function(a1, a2)
    -- Line: 14
    -- upvalues: u34 (val), mockNavigation (val), mockStyle (val), Roact (val), RoactRodux (val)
    local v1 = a2 or {}
    return Roact.createElement(
        RoactRodux.StoreProvider,
        {store = v1.store or u34},
        {children = mockStyle((v1.mockNavigation or mockNavigation)(a1))}
    )
end