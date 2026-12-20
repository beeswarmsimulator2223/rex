-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Component
-- Decompile time: 0.89 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local useCrossExperienceVoice = require(CrossExperienceVoice.Hooks.useCrossExperienceVoice)
local FFlagEnableCEVForceInitialize = (require(CrossExperienceVoice.Flags)).FFlagEnableCEVForceInitialize

return function() -- Line: 6; upvalues: useCrossExperienceVoice (val), FFlagEnableCEVForceInitialize (val)
    useCrossExperienceVoice({forceInitializeStoreOnMount = if not FFlagEnableCEVForceInitialize then nil else true})
    return nil
end