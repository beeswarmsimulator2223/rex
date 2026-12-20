-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedExperimentDefinition.SharedExperimentDefinition.FlyoutSidePanelIXP
-- Decompile time: 11.05 ms

local Parent = script.Parent.Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local u12 = game:DefineFastInt("FlyoutTestVariantRollout12", -1)
local u18 = game:DefineFastFlag("EnableFlyoutIxp11", false)
local u24 = game:DefineFastString("FlyoutIxpLayer", "Universality.MorePage")
local u30 = game:DefineFastString("FlyoutIxpVariantKey", "flyout_side_panel_type")
local u36 = game:DefineFastInt("IxpFlyoutControl", 0)
local u42 = game:DefineFastInt("IxpFlyoutVariantAlternateEntry", 1)
local u48 = game:DefineFastInt("IxpFlyoutVariantHamburger", 2)
local u54 = game:DefineFastInt("IxpFlyoutVariantNoSubTabs", 3)
local u60 = game:DefineFastInt("IxpFlyoutVariantRemovalRobuxIcon", 4)
local u66 = game:DefineFastFlag("FlyoutShowFriendsSortForCurrentVariant", false)
local u72 = game:DefineFastFlag("EnableFlyoutExposure", false)
local u78 = game:DefineFastFlag("FlyoutFacepileEnableProfileEntry", false)
local u84 = game:DefineFastFlag("FlyoutDisallowAlternativeEntryOnProfileEntryEnabled", false)
local FFlagSubTabRemoveFlyoutDependency = require(Parent.SharedFlags).FFlagSubTabRemoveFlyoutDependency
local u94 = game:DefineFastFlag("HiddenFriendsSortHeaderAddSubTabDependency", false)
local FFlagAppIaHomeSubTab = require(Parent.SharedFlags).FFlagAppIaHomeSubTab
local FFlagEnableSubTabOverride = require(Parent.SharedFlags).FFlagEnableSubTabOverride
local FFlagSubTabHideChartsForNonArgo = require(Parent.SharedFlags).FFlagSubTabHideChartsForNonArgo
local FFlagEnableChartsInFlyout = require(Parent.SharedFlags).FFlagEnableChartsInFlyout
local u116 = game:DefineFastInt("FlyoutAmpGatedVariant", 2)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local u120 = nil
local u121 = nil

local function getIXPVariant()
    -- Line: 36
    -- upvalues: u12 (val), u18 (val), u36 (val), u120 (ref), ExperimentCacheManager (val), u24 (val), u72 (val)
    -- upvalues: u30 (val)
    local v1

    if u12 ~= -1 then
        return u12
    end

    if not u18 then
        return u36
    end

    if u120 == nil then
        v1 = ExperimentCacheManager.default:getLayerVariables(u24)

        if u72 and v1 ~= nil then
            ExperimentCacheManager.default:logLayerExposure(u24)
        end

        u120 = v1 or {}
    end

    v1 = u120[u30]

    if v1 == nil then
        return u36
    end

    return (tonumber(v1))
end

local function getVariant()
    -- Line: 57
    -- upvalues: u121 (ref), UniversalAppPolicy (val), u116 (val), getIXPVariant (val)
    if u121 ~= nil then
        return u121
    end

    u121 = if not UniversalAppPolicy.getAppFeaturePolicies().getFlyoutSidePanelEnabled() then
        getIXPVariant()
    else
        u116

    return u121
end

return {
    isFlyoutSidePanelEnabled = function() -- Line: 71; upvalues: u121 (ref), UniversalAppPolicy (val), u116 (val), getIXPVariant (val), u36 (val)
        if u121 == nil then
            u121 = if not UniversalAppPolicy.getAppFeaturePolicies().getFlyoutSidePanelEnabled() then
                getIXPVariant()
            else
                u116
        end

        return u121 ~= u36
    end,
    isProfileEntryRemoved = function()
        -- Line: 77
        -- upvalues: u121 (ref), UniversalAppPolicy (val), u116 (val), getIXPVariant (val), u48 (val), u78 (val)
        -- upvalues: u42 (val), u54 (val), u36 (val)
        local v1

        if u121 == nil then
            u121 = if not UniversalAppPolicy.getAppFeaturePolicies().getFlyoutSidePanelEnabled() then
                getIXPVariant()
            else
                u116
        end

        if u121 == u48 then
            return false
        end

        if not u78 then
            return v1 ~= u36
        end

        if v1 ~= u42 and v1 ~= u54 then
            return v1 ~= u36
        end

        return false
    end,
    isFriendsSortHeaderHiddenInFlyoutIxp = function()
        -- Line: 136
        -- upvalues: FFlagEnableSubTabOverride (val), u66 (val), FFlagEnableChartsInFlyout (val), u121 (ref)
        -- upvalues: UniversalAppPolicy (val), u116 (val), getIXPVariant (val), u36 (val), u94 (val)
        -- upvalues: FFlagAppIaHomeSubTab (val)
        if FFlagEnableSubTabOverride then
            return not u66
        end

        local v1 = FFlagEnableChartsInFlyout

        if v1 then
            if u121 == nil then
                u121 = if not UniversalAppPolicy.getAppFeaturePolicies().getFlyoutSidePanelEnabled() then
                    getIXPVariant()
                else
                    u116
            end

            v1 = u121 ~= u36
        end

        if v1 then
            return false
        end

        if u94 then
            return FFlagAppIaHomeSubTab and not u66
        end

        return not u66
    end,
    isAlternateEntryPointEnabled = function()
        -- Line: 96
        -- upvalues: u121 (ref), UniversalAppPolicy (val), u116 (val), getIXPVariant (val), u84 (val), u48 (val)
        -- upvalues: u78 (val), u42 (val), u54 (val), u36 (val)
        local v1

        if u121 == nil then
            u121 = if not UniversalAppPolicy.getAppFeaturePolicies().getFlyoutSidePanelEnabled() then
                getIXPVariant()
            else
                u116
        end

        local v2 = u121

        if not u84 then
            v1 = true

            if v2 ~= u42 then
                v1 = v2 == u54
            end

            return v1
        end

        if u121 == nil then
            u121 = if not UniversalAppPolicy.getAppFeaturePolicies().getFlyoutSidePanelEnabled() then
                getIXPVariant()
            else
                u116
        end

        local v3 = u121
        v1 = if v3 ~= u48 then
            if not u78 then
                v3 ~= u36
            else
                if v3 == u42 then false else if v3 ~= u54 then v3 ~= u36 else false
        else
            false

        if v1 then
            v1 = true

            if v2 ~= u42 then
                v1 = v2 == u54
            end
        end

        return v1
    end,
    isRobuxIconRemoved = function()
        -- Line: 107
        -- upvalues: u121 (ref), UniversalAppPolicy (val), u116 (val), getIXPVariant (val), u60 (val)
        if u121 == nil then
            u121 = if not UniversalAppPolicy.getAppFeaturePolicies().getFlyoutSidePanelEnabled() then
                getIXPVariant()
            else
                u116
        end

        return u121 == u60
    end,
    isScrollAwayEnabled = function()
        -- Line: 113
        -- upvalues: u121 (ref), UniversalAppPolicy (val), u116 (val), getIXPVariant (val), u36 (val)
        if u121 == nil then
            u121 = if not UniversalAppPolicy.getAppFeaturePolicies().getFlyoutSidePanelEnabled() then
                getIXPVariant()
            else
                u116
        end

        return u121 ~= u36
    end,
    isHomeSubTabEnabled = function()
        -- Line: 118
        -- upvalues: FFlagEnableSubTabOverride (val), FFlagEnableChartsInFlyout (val), u121 (ref)
        -- upvalues: UniversalAppPolicy (val), u116 (val), getIXPVariant (val), u36 (val)
        -- upvalues: FFlagSubTabRemoveFlyoutDependency (val), u42 (val), u48 (val)
        if FFlagEnableSubTabOverride then
            return true
        end

        local v1 = FFlagEnableChartsInFlyout

        if v1 then
            if u121 == nil then
                u121 = if not UniversalAppPolicy.getAppFeaturePolicies().getFlyoutSidePanelEnabled() then
                    getIXPVariant()
                else
                    u116
            end

            v1 = u121 ~= u36
        end

        if v1 then
            return false
        end

        if FFlagSubTabRemoveFlyoutDependency then
            return true
        end

        if u121 == nil then
            u121 = if not UniversalAppPolicy.getAppFeaturePolicies().getFlyoutSidePanelEnabled() then
                getIXPVariant()
            else
                u116
        end

        v1 = u121
        local v2 = true

        if v1 ~= u42 then
            v2 = v1 == u48
        end

        return v2
    end,
    isChartsInSubTab = function()
        -- Line: 132
        -- upvalues: FFlagSubTabHideChartsForNonArgo (val), FFlagEnableChartsInFlyout (val), u121 (ref)
        -- upvalues: UniversalAppPolicy (val), u116 (val), getIXPVariant (val), u36 (val)
        local v1 = FFlagSubTabHideChartsForNonArgo

        if not v1 then
            v1 = FFlagEnableChartsInFlyout

            if v1 then
                if u121 == nil then
                    u121 = if not UniversalAppPolicy.getAppFeaturePolicies().getFlyoutSidePanelEnabled() then
                        getIXPVariant()
                    else
                        u116
                end

                v1 = u121 ~= u36
            end
        end

        return not v1
    end,
    isChartsInFlyoutEnabled = function()
        -- Line: 91
        -- upvalues: FFlagEnableChartsInFlyout (val), u121 (ref), UniversalAppPolicy (val), u116 (val)
        -- upvalues: getIXPVariant (val), u36 (val)
        local v1 = FFlagEnableChartsInFlyout

        if v1 then
            if u121 == nil then
                u121 = if not UniversalAppPolicy.getAppFeaturePolicies().getFlyoutSidePanelEnabled() then
                    getIXPVariant()
                else
                    u116
            end

            v1 = u121 ~= u36
        end

        return v1
    end,
}