-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Common.AppAmpWizardLaunchBridge
-- Decompile time: 1.45 ms

local Parent = (script:FindFirstAncestor("AmpUpsell")).Parent
local Signal = (require(Parent.AppCommonLib)).Signal

require(script.Parent.Types)

local u16 = Signal.new()

return {
    requestOpen = function(a1) -- Line: 26; upvalues: u16 (val); types: a1: table
        local v1 = {handled = false, params = a1}
        u16:fire(v1)

        return v1.handled
    end,
    subscribe = function(a1) -- Line: 33; upvalues: u16 (val); types: a1: function
        return u16:connect(function(a1_2) -- Line: 34; upvalues: a1 (val); types: a1_2: table
            if a1_2.handled then
                return
            end

            a1_2.handled = true
            a1(a1_2.params)
        end)
    end,
}