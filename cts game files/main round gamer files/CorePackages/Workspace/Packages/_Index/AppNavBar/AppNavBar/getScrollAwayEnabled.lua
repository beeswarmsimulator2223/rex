-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppNavBar.AppNavBar.getScrollAwayEnabled
-- Decompile time: 1.84 ms

local Parent = script.Parent.Parent
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local SharedFlags = require(Parent.SharedFlags)
local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local FFlagAppIaScrollAwayGuac = SharedFlags.FFlagAppIaScrollAwayGuac
local u16 = game:DefineFastFlag("EnableFlyoutWithScrollAway2", false)
local FlyoutSidePanelIXP = require(Parent.SharedExperimentDefinition).FlyoutSidePanelIXP

local function getScrollAwayEnabled()
    -- Line: 12
    -- upvalues: FFlagAppIaScrollAway (val), FFlagAppIaScrollAwayGuac (val), UniversalAppPolicy (val), u16 (val)
    -- upvalues: FlyoutSidePanelIXP (val)
    if not FFlagAppIaScrollAway then
        return false
    end

    if FFlagAppIaScrollAwayGuac
        and not UniversalAppPolicy.getAppFeaturePolicies().getAppIaScrollAwayEnabled() then
        return false
    end

    if u16 and FlyoutSidePanelIXP.isScrollAwayEnabled() then
        return true
    end

    return false
end

local u22 = nil

return function()
    -- Line: 29
    -- upvalues: u22 (ref), FFlagAppIaScrollAway (val), FFlagAppIaScrollAwayGuac (val), UniversalAppPolicy (val)
    -- upvalues: u16 (val), FlyoutSidePanelIXP (val)
    if u22 == nil then
        u22 = if FFlagAppIaScrollAway then
            if not FFlagAppIaScrollAwayGuac then
                if not u16 then false else not not FlyoutSidePanelIXP.isScrollAwayEnabled()
            else
                if UniversalAppPolicy.getAppFeaturePolicies().getAppIaScrollAwayEnabled() then
                    if not u16 then false else not not FlyoutSidePanelIXP.isScrollAwayEnabled()
                else
                    false
        else
            false
    end

    return u22
end