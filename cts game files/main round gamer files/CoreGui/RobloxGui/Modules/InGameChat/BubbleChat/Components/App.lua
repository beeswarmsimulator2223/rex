-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Components.App
-- Decompile time: 1.65 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local BubbleChatBillboards = require(script.Parent.BubbleChatBillboards)
local v1 = Roact.Component:extend("App")
v1.validateProps = t.strictInterface({store = t.table})

function v1.render(a1) -- Line: 19; upvalues: Roact (val), RoactRodux (val), BubbleChatBillboards (val)
    return Roact.createElement(
        RoactRodux.StoreProvider,
        {store = a1.props.store},
        {BubbleChatBillboards = Roact.createElement(BubbleChatBillboards)}
    )
end

return v1