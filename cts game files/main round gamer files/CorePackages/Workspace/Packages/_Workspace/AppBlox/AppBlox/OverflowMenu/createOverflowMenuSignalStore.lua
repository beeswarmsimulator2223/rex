-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.OverflowMenu.createOverflowMenuSignalStore
-- Decompile time: 2.59 ms

local Parent = (script:FindFirstAncestor("AppBlox")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 14; upvalues: Signals (val)
    local u3, u4 = Signals.createSignal(nil)
    return {
        getActiveMenuKey = u3,
        getIsMenuOpen = function(a1) -- Line: 17; upvalues: u3 (val); types: a1: string
            return u3(false) == a1
        end,
        openMenu = function(a1) -- Line: 22; upvalues: u4 (val); types: a1: string
            u4(a1)
        end,
        closeMenu = function(a1) -- Line: 26; upvalues: u3 (val), u4 (val); types: a1: string
            if u3(false) == a1 then
                u4(nil)
            end
        end,
        toggleMenu = function(a1) -- Line: 32; upvalues: u3 (val), u4 (val); types: a1: string
            if not (u3(false) == a1) then
                u4(a1)
                return
            end

            if not (u3(false) == a1) then
                return
            end

            u4(nil)
        end,
    }
end