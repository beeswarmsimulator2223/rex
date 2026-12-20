-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Flags.InternationalNamesIXP
-- Decompile time: 1.42 ms

game:DefineFastFlag("InternationalNamesEnabledForAll", false)

local u11 = game:DefineFastString("InternationalNamesIXPLayer", "Social.InternationalDisplayName")
local u17 = game:DefineFastString("InternationalNamesIXPExperimentDefinition", "enableInternationalNames")
local IXPService = game:GetService("IXPService")
local Parent = (script:FindFirstAncestor("EditProfile")).Parent
local useUserExperiment = (require(Parent.RoactAppExperiment)).useUserExperiment

local function internationalNamesEnabledForAll() -- Line: 14
    return game:GetFastFlag("InternationalNamesEnabledForAll")
end

local function isExperimentEnabled(a1) -- Line: 18; upvalues: u11 (val), u17 (val)
    local v1 = (a1 or {})[u11] or {}
    local FastFlag = true

    if v1[u17] ~= true then
        FastFlag = game:GetFastFlag("InternationalNamesEnabledForAll")
    end

    return FastFlag
end

return {
    FFlagIsExperimentEnabled = isExperimentEnabled,
    useIsExperimentEnabled = function(a1)
        -- Line: 28
        -- upvalues: useUserExperiment (val), u11 (val), isExperimentEnabled (val)
        -- types: a1: table
        return useUserExperiment(
            {u11},
            isExperimentEnabled,
            (a1 or {isExposureEnabled = false}).isExposureEnabled
        )
    end,
    logExposure = function() -- Line: 32; upvalues: IXPService (val), u11 (val)
        IXPService:LogUserLayerExposure(u11)
    end,
}