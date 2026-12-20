-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.getSduiPolicyStore
-- Decompile time: 1.31 ms

local Parent = script:FindFirstAncestor("SduiCoreSystem").Parent
local Signals = require(Parent.Signals)

require(Parent.UniversalAppPolicy)

local function createSduiPolicyStore() -- Line: 13; upvalues: Signals (val)
    local v1, v2 = Signals.createSignal(nil)
    return {getAppPolicy = v1, setAppPolicy = v2}
end

local u13 = nil

return function() -- Line: 24; upvalues: u13 (ref), Signals (val)
    if u13 == nil then
        local v1, v2 = Signals.createSignal(nil)
        u13 = {getAppPolicy = v1, setAppPolicy = v2}
    end

    return u13
end