-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.Experiments.DesktopUpsellExperiment
-- Decompile time: 1.87 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
local IXPServiceWrapper = require(Parent_4.IXPServiceWrapper).IXPServiceWrapper
local u14 = game:DefineFastFlag("NewUpsellModalExperimentForDesktopV2", false)
local u20 = game:DefineFastString("DesktopUpsellIXPLayer", "Payments.Optimization.InExperienceUpsell.Desktop.UI")
local u21 = {Control = 0, OpenRobuxStore = 1, OpenPaymentsPage = 2}

return {
    variants = u21,
    getVariant = function() -- Line: 14; upvalues: u14 (val), u21 (val), IXPServiceWrapper (val), u20 (val)
        if not u14 then
            return u21.Control
        end

        local LayerData = IXPServiceWrapper:GetLayerData(u20)

        if LayerData and LayerData.newUpsellModalVariant ~= nil then
            return LayerData.newUpsellModalVariant
        end

        return u21.Control
    end,
    logExposure = function() -- Line: 29; upvalues: u14 (val), IXPServiceWrapper (val), u20 (val)
        if not u14 then
            return
        end

        IXPServiceWrapper:LogUserLayerExposure(u20)
    end,
    shouldShowNewModal = function() -- Line: 37; upvalues: u14 (val), IXPServiceWrapper (val), u20 (val), u21 (val)
        local Control

        if u14 then
            IXPServiceWrapper:LogUserLayerExposure(u20)
        end

        if u14 then
            local LayerData = IXPServiceWrapper:GetLayerData(u20)
            Control = if not LayerData then
                u21.Control
            else
                if LayerData.newUpsellModalVariant ~= nil then
                    LayerData.newUpsellModalVariant
                else
                    u21.Control
        else
            Control = u21.Control
        end

        return Control ~= u21.Control
    end,
}