-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Stores.getCanGiftStore
-- Decompile time: 0.42 ms

local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local Signals = require(Parent.Signals)
local createCanGiftStore = require(Gifting.Stores.createCanGiftStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createCanGiftStore (val)
    return createCanGiftStore()
end)