-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Utils.displayEuConsentPrompt
-- Decompile time: 3.38 ms

local HttpService = game:GetService("HttpService")
local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local default = require(Parent.CrossExperienceVoice).CrossExperienceVoiceManager.default
local SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY = require(SquadsCore.Common.Constants).SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY
local SQUAD_VOICE_EU_MODAL_SEEN_KEY = require(SquadsCore.Common.Constants).SQUAD_VOICE_EU_MODAL_SEEN_KEY
local SquadPromptType = require(SquadsCore.Enums.SquadPromptType)
local setTableAppStorageKey = (require(SquadsCore.Utils.appStorageAccess)).setTableAppStorageKey

return function(a1, a2, a3, a4)
    -- Line: 13
    -- upvalues: SquadPromptType (val), setTableAppStorageKey (val), SQUAD_VOICE_EU_MODAL_SEEN_KEY (val)
    -- upvalues: HttpService (val), SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY (val), default (val)
    -- types: a1: function, a2: string, a3: table, a4: table
    return function(a1_2)
        -- Line: 19
        -- upvalues: a1 (val), SquadPromptType (upval), a3 (val), a2 (val), a4 (val), setTableAppStorageKey (upval)
        -- upvalues: SQUAD_VOICE_EU_MODAL_SEEN_KEY (upval), HttpService (upval)
        -- upvalues: SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY (upval), default (upval)
        a1(
            a1_2,
            {
                promptType = SquadPromptType.EuVoiceConsentPrompt,
                onConfirm = function()
                    -- Line: 22
                    -- upvalues: a3 (upval), a2 (upval), a4 (upval), setTableAppStorageKey (upval)
                    -- upvalues: SQUAD_VOICE_EU_MODAL_SEEN_KEY (upval), HttpService (upval)
                    -- upvalues: SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY (upval), default (upval)
                    a3[a2] = true
                    a4[a2] = true

                    setTableAppStorageKey(SQUAD_VOICE_EU_MODAL_SEEN_KEY, HttpService:JSONEncode(a3))
                    setTableAppStorageKey(SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY, HttpService:JSONEncode(a4))
                    default.default.VoiceEuModalConsented:Fire()
                end,
                onCancel = function()
                    -- Line: 32
                    -- upvalues: a3 (upval), a2 (upval), setTableAppStorageKey (upval)
                    -- upvalues: SQUAD_VOICE_EU_MODAL_SEEN_KEY (upval), HttpService (upval), default (upval)
                    a3[a2] = true
                    setTableAppStorageKey(SQUAD_VOICE_EU_MODAL_SEEN_KEY, HttpService:JSONEncode(a3))
                    default.default.VoiceEuModalRefused:Fire()
                end,
            }
        )
    end
end