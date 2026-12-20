-- Script path: game:GetService("CorePackages").Packages._Index.RoactRodux.RoactRodux.StoreProvider
-- Decompile time: 0.98 ms

local Roact = require(script.Parent.Parent.Roact)
local StoreContext = require(script.Parent.StoreContext)
local v1 = Roact.Component:extend("StoreProvider")

function v1.validateProps(a1) -- Line: 7
    if a1.store == nil then
        return false, "Error initializing StoreProvider. Expected a `store` prop to be a Rodux store."
    end

    return true
end

function v1.init(a1, a2) -- Line: 15
    a1.store = a2.store
end

function v1.render(a1) -- Line: 19; upvalues: Roact (val), StoreContext (val)
    return Roact.createElement(
        StoreContext.Provider,
        {value = a1.store},
        Roact.oneChild(a1.props[Roact.Children])
    )
end

return v1