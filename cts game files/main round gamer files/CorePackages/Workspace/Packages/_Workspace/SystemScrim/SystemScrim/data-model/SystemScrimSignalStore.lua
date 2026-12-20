-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SystemScrim.SystemScrim["data-model"].SystemScrimSignalStore
-- Decompile time: 1.16 ms

local Parent = (script:FindFirstAncestor("SystemScrim")).Parent
local Signals = require(Parent.Signals)

local function createDefaultStates() -- Line: 17; upvalues: Signals (val)
    local v1, v2 = Signals.createSignal(false)
    local v3, v4 = Signals.createSignal(1)
    local v5, v6 = Signals.createSignal(true)

    return {
        visible = v1,
        setVisibility = v2,
        transparency = v3,
        setTransparency = v4,
        autoDismiss = v5,
        setAutoDismiss = v6,
        backgroundScrimActivated = Instance.new("BindableEvent"),
    }
end

return Signals.createComputed(function(a1) -- Line: 35; upvalues: createDefaultStates (val)
    return (createDefaultStates())
end)