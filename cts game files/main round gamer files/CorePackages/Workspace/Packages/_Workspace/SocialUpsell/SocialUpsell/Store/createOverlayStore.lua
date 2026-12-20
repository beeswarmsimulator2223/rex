-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Store.createOverlayStore
-- Decompile time: 2.28 ms

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local Signals = require(Parent.Signals)

require(SocialUpsell.Types)

local u12 = {overlayProps = {}}

return function() -- Line: 19; upvalues: Signals (val), u12 (val)
    local u5, u6 = Signals.createSignal(table.clone(u12))
    local v1 = Signals.createComputed(function(a1) -- Line: 21; upvalues: u5 (val)
        return u5(a1).overlayType
    end)

    return {
        getCurrentOverlay = u5,
        setCurrentOverlay = function(a1, a2) -- Line: 27; upvalues: u6 (val)
            u6({overlayType = a1, overlayProps = a2})
        end,
        getCurrentOverlayType = v1,
        dismissCurrentOverlay = function() -- Line: 34; upvalues: u6 (val), u12 (upval)
            u6(table.clone(u12))
        end,
    }
end