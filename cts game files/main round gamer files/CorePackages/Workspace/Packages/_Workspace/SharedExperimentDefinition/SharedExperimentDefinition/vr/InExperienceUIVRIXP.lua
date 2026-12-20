-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedExperimentDefinition.SharedExperimentDefinition.vr.InExperienceUIVRIXP
-- Decompile time: 4.24 ms

local Parent = script:FindFirstAncestor("SharedExperimentDefinition").Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local u15 = game:DefineFastString("LuaAppIECVRLayerName", "PlatformExcellence.VR.SpatialUI")
local u21 = game:DefineFastString("LuaAppIECVRVariantKey", "spatial_ui_type")
local u27 = game:DefineFastInt("LuaAppIECVRVariantNoSpatialUI", 0)
local u33 = game:DefineFastInt("LuaAppIECVRVariantSpatialUIWithDragging", 1)
local u39 = game:DefineFastInt("LuaAppIECVRVariantSpatialUIWithoutDragging", 2)
local u45 = game:DefineFastInt("LuaAppIECVRVariantSpatialUIMovePanelToCenter", 3)
local u51 = game:DefineFastFlag("LuaAppIECVRIxpEnabled8", false)
local FFlagEnableUIManagerPackgify = require(Parent.SharedFlags).FFlagEnableUIManagerPackgify
local u61 = game:DefineFastFlag("EnableSpatialUIScalingFix", false)
local u67 = game:DefineFastFlag("EnableSpatialUICameraTypeFix8", false)
local u73 = game:DefineFastFlag("LuaAppIECVREnabled8", false)
local u79 = game:DefineFastFlag("SpatialUIEnableDrag8", false)
local u85 = game:DefineFastFlag("SpatialUIEnableMovePanelToCenter8", false)
local u91 = game:DefineFastFlag("EnableSpatialUIPlaceFilter", false)
local u92 = {}
u92.__index = u92

function u92.new() -- Line: 40; upvalues: u92 (val)
    local v1 = {}
    setmetatable(v1, u92)

    return v1
end

function u92:getIXPVariant() -- Line: 48; upvalues: ExperimentCacheManager (val), u15 (val), u21 (val), u27 (val)
    local v1

    if self._layer_data == nil then
        v1 = ExperimentCacheManager.default:getLayerVariables(u15) or {}
        self._layer_data = v1
    end

    v1 = self._layer_data[u21] or nil

    if v1 == nil then
        return u27
    end

    return (tonumber(v1))
end

function u92.isDependencyFlagsEnabled() -- Line: 60; upvalues: FFlagEnableUIManagerPackgify (val), u91 (val)
    return FFlagEnableUIManagerPackgify and not u91
end

function u92:isInExperienceUIVREnabled() -- Line: 64; upvalues: u73 (val), u51 (val), u27 (val)
    if not self:isDependencyFlagsEnabled() then
        return false
    end

    if u73 then
        return true
    end

    if not u51 then
        return false
    end

    return self:getIXPVariant() ~= u27
end

function u92.isDraggingAllowed(a1) -- Line: 78; upvalues: u79 (val), u85 (val), u33 (val), u39 (val), u45 (val)
    if not a1:isInExperienceUIVREnabled() then
        return false
    end

    if u79 then
        return not u85
    end

    if u85 then
        return false
    end

    local v1 = a1:getIXPVariant()

    if v1 == u33 then
        return true
    end

    if v1 == u39 or v1 == u45 then
        return false
    end

    return u79
end

function u92.isMovePanelToCenter(a1) -- Line: 101; upvalues: u85 (val), u45 (val)
    if not a1:isInExperienceUIVREnabled() then
        return false
    end

    if u85 then
        return true
    end

    return a1:getIXPVariant() == u45
end

function u92.isSpatialUICameraTypeFixEnabled(a1) -- Line: 112; upvalues: u67 (val)
    return u67
end

function u92.isSpatialUIScalingFixEnabled(a1) -- Line: 116; upvalues: u61 (val)
    return u61
end

return (u92.new())