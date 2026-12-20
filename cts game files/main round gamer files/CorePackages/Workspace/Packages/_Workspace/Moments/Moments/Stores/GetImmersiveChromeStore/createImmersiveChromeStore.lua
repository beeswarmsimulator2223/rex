-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetImmersiveChromeStore.createImmersiveChromeStore
-- Decompile time: 1.56 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 37; upvalues: createSignal (val)
    local v1, u3 = createSignal(true)
    local u4 = nil
    local v2, u8 = createSignal(false)

    return {
        getChromeVisible = v1,
        setChromeVisible = function(a1) -- Line: 45; upvalues: u3 (val); types: a1: boolean
            u3(a1)
        end,
        revealChrome = function() -- Line: 57; upvalues: u4 (ref), u3 (val)
            if u4 ~= nil then
                u4()
                return
            end

            u3(true)
        end,
        setRevealHandler = function(a1) -- Line: 53; upvalues: u4 (ref); types: a1: function?
            u4 = a1
        end,
        getOverlayCovering = v2,
        setOverlayCovering = function(a1) -- Line: 49; upvalues: u8 (val); types: a1: boolean
            u8(a1)
        end,
    }
end