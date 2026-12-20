-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.IXPManager
-- Decompile time: 2.66 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local dependencies = require(CrossExperienceVoice.dependencies)
local SharedFlags = dependencies.SharedFlags
local ExperimentCacheManager = dependencies.ExperimentCacheManager.ExperimentCacheManager
local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice
local u17 = game:DefineFastString("CrossExpVoiceIXPLayer", "Social.PartyVoice")
local u23 = game:DefineFastString("DebugCrossExpVoiceIXPLayer", "")
local EngineFeature = game:GetEngineFeature("PartyVoiceVolume")
local u29 = {}
u29.__index = u29
local u30 = {
    CrossExpVoiceDebugVariant_0 = {partyVoiceExp = false},
    CrossExpVoiceDebugVariant_1 = {partyVoiceExp = true},
}

function u29.new() -- Line: 47; upvalues: u29 (val)
    local v1 = {initialized = false, variant = {}}
    setmetatable(v1, u29)

    return v1
end

function u29.initialize(a1) -- Line: 58; upvalues: ExperimentCacheManager (val), u17 (val), u23 (val), u30 (val)
    local v1 = ExperimentCacheManager.default:getLayerVariables(u17)

    if v1 ~= nil then
        a1.initialized = true
        a1.variant = table.clone(v1)
    end

    if u23 ~= "None" then
        a1.initialized = true
        local variant = u30[u23] or a1.variant
        a1.variant = variant
    end
end

function u29.logLayerExposure(a1) -- Line: 72; upvalues: ExperimentCacheManager (val), u17 (val)
    ExperimentCacheManager.default:logLayerExposure(u17)
end

function u29.getHasPartyVoiceVolume() -- Line: 76; upvalues: EngineFeature (val), u29 (val)
    return EngineFeature and u29.default.variant.partyVoiceExp
end

u29.default = if not GetFFlagEnableCrossExpVoice() then nil else u29.new()

return u29