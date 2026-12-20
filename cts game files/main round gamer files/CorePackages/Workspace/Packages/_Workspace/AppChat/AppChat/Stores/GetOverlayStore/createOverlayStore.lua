-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetOverlayStore.createOverlayStore
-- Decompile time: 1.78 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Signals = require(Parent.Signals)
local u9 = {overlayProps = {}}

return function() -- Line: 32; upvalues: Signals (val), u9 (val)
    local v1, u6 = Signals.createSignal(table.clone(u9))
    local v2, v3 = Signals.createSignal({})

    return {
        getCurrentOverlay = v1,
        showOverlay = function(a1, a2) -- Line: 38; upvalues: u6 (val); types: a1: string
            u6({overlayType = a1, overlayProps = a2})
        end,
        dismissOverlay = function() -- Line: 44; upvalues: u6 (val), u9 (upval)
            u6(table.clone(u9))
        end,
        getOverlayDefaultProps = v2,
        setOverlayDefaultProps = v3,
    }
end