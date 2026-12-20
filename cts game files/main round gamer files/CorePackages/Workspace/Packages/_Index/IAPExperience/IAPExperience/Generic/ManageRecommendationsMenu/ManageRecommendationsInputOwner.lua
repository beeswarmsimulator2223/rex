-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.ManageRecommendationsMenu.ManageRecommendationsInputOwner
-- Decompile time: 1.72 ms

local Parent = (script:FindFirstAncestor("IAPExperience")).Parent
local Signals = require(Parent.Signals)
local u11, u12 = Signals.createSignal(nil)
local u15, u16 = Signals.createSignal(false)

return {
    setTrigger = function(a1) -- Line: 19; upvalues: u12 (val); types: a1: userdata?
        u12(a1)
    end,
    setActive = function(a1) -- Line: 23; upvalues: u16 (val); types: a1: boolean
        u16(a1)
    end,
    reset = function() -- Line: 27; upvalues: u12 (val), u16 (val)
        u12(nil)
        u16(false)
    end,
    isOpen = function() -- Line: 33; upvalues: u15 (val)
        return u15(false)
    end,
    ownsInput = function(a1) -- Line: 38; upvalues: u15 (val), u11 (val); types: a1: userdata?
        if u15(false) then
            return true
        end

        local v1 = u11(false)

        if v1 ~= nil and a1 ~= nil then
            local v2 = true

            if a1 ~= v1 then
                v2 = a1:IsDescendantOf(v1)
            end

            return v2
        end

        return false
    end,
}