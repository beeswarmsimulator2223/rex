-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.ReactPageSignal
-- Decompile time: 0.60 ms

local CorePackages = game:GetService("CorePackages")
local Signals = require(CorePackages.Packages.Signals)

require(script.Parent.EnumReactPage)

return Signals.createComputed(function() -- Line: 11; upvalues: Signals (val)
    local v1, v2 = Signals.createSignal(nil)
    return {currentReactPage = v1, setCurrentReactPage = v2}
end)