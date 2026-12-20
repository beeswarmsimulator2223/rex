-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetRootedNavigationStore.createRootedNavigationStore
-- Decompile time: 2.33 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 14; upvalues: Signals (val)
    local u3, u4 = Signals.createSignal(false)
    local u5 = 0
    local u6 = nil

    local function cancelNavigation() -- Line: 19; upvalues: u6 (ref), u4 (val)
        u6 = nil
        u4(false)
    end

    return {
        getIsNavigationPending = u3,
        beginNavigation = function() -- Line: 26; upvalues: u5 (ref), u6 (ref), u4 (val)
            u5 = u5 + 1
            u6 = u5

            u4(true)

            return u5
        end,
        completeNavigation = function(a1) -- Line: 32; upvalues: u3 (val), u6 (ref), u4 (val); types: a1: number?
            if u3(false) and a1 == u6 then
                u6 = nil
                u4(false)
            end
        end,
        cancelNavigation = cancelNavigation,
        reset = cancelNavigation,
    }
end