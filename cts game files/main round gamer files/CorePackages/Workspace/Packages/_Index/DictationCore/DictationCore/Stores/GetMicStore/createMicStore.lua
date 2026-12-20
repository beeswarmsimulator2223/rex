-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DictationCore.DictationCore.Stores.GetMicStore.createMicStore
-- Decompile time: 1.53 ms

local Parent = (script:FindFirstAncestor("DictationCore")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 30; upvalues: Signals (val)
    local u3, u4 = Signals.createSignal(nil)
    local u5 = nil
    local u6 = 0

    return {
        getHolderId = u3,
        createHolderId = function() -- Line: 38; upvalues: u6 (ref)
            u6 = u6 + 1
            return u6
        end,
        hold = function(a1, a2) -- Line: 43; upvalues: u3 (val), u5 (ref), u4 (val); types: a1: number, a2: function
            local v1 = u3(false)

            if v1 ~= nil and v1 ~= a1 then
                return false
            end

            u5 = a2

            if v1 == nil then
                u4(a1)
            end

            return true
        end,
        steal = function(a1, a2) -- Line: 55; upvalues: u3 (val), u5 (ref), u4 (val); types: a1: number, a2: function
            local v1 = u3(false)
            local v2 = u5
            u5 = a2

            if v1 == a1 then
                return
            end

            u4(a1)

            if v1 ~= nil and v2 ~= nil then
                v2()
            end
        end,
        drop = function(a1) -- Line: 71; upvalues: u3 (val), u5 (ref), u4 (val); types: a1: number
            if u3(false) ~= a1 then
                return
            end

            u5 = nil
            u4(nil)
        end,
        reset = function() -- Line: 79; upvalues: u5 (ref), u4 (val)
            u5 = nil
            u4(nil)
        end,
    }
end