-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TrustAndSafetyIxp.TrustAndSafetyIxp.TrustAndSafetyIXPManager
-- Decompile time: 3.44 ms

local TrustAndSafetyIxp = script:FindFirstAncestor("TrustAndSafetyIxp")
local Parent = TrustAndSafetyIxp.Parent
local GetFFlagReportAnythingAnnotationIXP = require(Parent.SharedFlags).GetFFlagReportAnythingAnnotationIXP
local GetFStringReportAnythingAnnotationIXPLayerName = require(Parent.SharedFlags).GetFStringReportAnythingAnnotationIXPLayerName
local GetFFlagForceReportAnythingAnnotationEnabled = require(TrustAndSafetyIxp.Flags.GetFFlagForceReportAnythingAnnotationEnabled)
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local u30 = (require(Parent.CoreScriptsInitializer)).CoreLogger:new(script.Name)
local u31 = {}
u31.__index = u31

function u31.new(a1) -- Line: 19; upvalues: IXPServiceWrapper (val), u31 (val)
    local v1 = {
        _initialized = false,
        _ixpInitialized = false,
        _optionalScreenshotEnabled = false,
        _reportAnythingExperienceEnabled = false,
        _reportAnythingAvatarEnabled = false,
        _ixpServiceWrapper = a1 or IXPServiceWrapper,
        _callbacks = {},
    }
    setmetatable(v1, u31)

    return v1
end

function u31.getReportAnythingExperienceEnabled(a1)
    -- Line: 33
    -- upvalues: GetFFlagForceReportAnythingAnnotationEnabled (val)
    if GetFFlagForceReportAnythingAnnotationEnabled() then
        return true
    end

    return a1._reportAnythingExperienceEnabled or a1._optionalScreenshotEnabled
end

function u31.getReportAnythingAvatarEnabled(a1)
    -- Line: 40
    -- upvalues: GetFFlagForceReportAnythingAnnotationEnabled (val)
    if GetFFlagForceReportAnythingAnnotationEnabled() then
        return true
    end

    return a1._reportAnythingAvatarEnabled or a1._optionalScreenshotEnabled
end

function u31.waitForInitialization(a1, a2) -- Line: 47
    if a1._ixpInitialized then
        a2()
        return
    end

    table.insert(a1._callbacks, a2)
end

function u31.initialize(a1)
    -- Line: 55
    -- upvalues: GetFFlagReportAnythingAnnotationIXP (val), GetFStringReportAnythingAnnotationIXPLayerName (val)
    -- upvalues: u30 (val)
    if a1._initialized then
        return
    end

    a1._initialized = true

    local function invokeCallbacks() -- Line: 61; upvalues: a1 (val)
        for i, v in ipairs(a1._callbacks) do
            v()
        end

        a1._callbacks = {}
    end

    if GetFFlagReportAnythingAnnotationIXP() then
        task.spawn(function()
            -- Line: 74
            -- upvalues: a1 (val), GetFStringReportAnythingAnnotationIXPLayerName (upval), u30 (upval)
            -- upvalues: invokeCallbacks (val)
            a1._ixpServiceWrapper:WaitForInitialization()

            local LayerData = a1._ixpServiceWrapper:GetLayerData((GetFStringReportAnythingAnnotationIXPLayerName()))

            if LayerData then
                a1._optionalScreenshotEnabled = LayerData.OptionalScreenshotEnabled or false
                a1._reportAnythingExperienceEnabled = LayerData.OptionalScreenshotExperience or false
                a1._reportAnythingAvatarEnabled = LayerData.OptionalScreenshotAvatar or false
            end

            u30:debug("RA Optional Screenshot enabled (Avatar and/or Experience) or Select In Scene enabled? Both Avatar and Exp: {}, Exp: {}, Avatar: {}, Select in Scene: {}. Invoking {} callbacks.", a1._optionalScreenshotEnabled, a1._reportAnythingExperienceEnabled, a1._reportAnythingAvatarEnabled, a1._selectInSceneEnabled, #a1._callbacks)

            a1._ixpInitialized = true
            invokeCallbacks()
        end)
        return
    end

    a1._ixpInitialized = true
    invokeCallbacks()
end

u31.default = u31.new()

return u31