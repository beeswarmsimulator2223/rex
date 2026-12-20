-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.OdpAnalytics
-- Decompile time: 26.15 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)
local Players = game:GetService("Players")
local AuthAnalytics = require(Parent.AuthAnalytics)
local authButtonClick = AuthAnalytics.Events.authButtonClick
local authFormInteraction = AuthAnalytics.Events.authFormInteraction
local authModalShown = AuthAnalytics.Events.authModalShown
local authMsgShown = AuthAnalytics.Events.authMsgShown
local authPageload = AuthAnalytics.Events.authPageload

require(AmpV2Wizard.Types)

local OdpAnalyticsConstants = require(AmpV2Wizard.OdpAnalyticsConstants)

local function joinTokens(a1) -- Line: 59; types: a1: table
    local v1 = {}

    for i, j in a1 do
        if j ~= nil and j ~= "" then
            table.insert(v1, (tostring(j)))
        end
    end

    return table.concat(v1, " ")
end

local function buildState(a1, a2, a3)
    -- Line: 69
    -- upvalues: joinTokens (val), Players (val)
    -- types: a1: string?, a2: string?, a3: string?
    local v1 = {}
    local v2 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
    v1[1] = a1
    v1[2] = a2
    v1[3] = v2
    v1[4] = a3

    return joinTokens(v1)
end

local function requestDetails(a1) -- Line: 73; types: a1: table?
    local requestDetails = if a1 == nil then nil else a1.requestDetails

    if type(requestDetails) == "table" then
        return requestDetails
    end

    return nil
end

local function settingNameFromRequestDetails(a1) -- Line: 78; types: a1: table?
    if a1 == nil then
        return nil
    end

    local v1 = nil

    for i in a1 do
        if type(i) == "string" and i ~= "" and v1 == nil then
            v1 = i
            continue
        end

        return nil
    end

    return v1
end

local function buildParentalState(a1, a2, a3, a4, a5, a6)
    -- Line: 92
    -- upvalues: OdpAnalyticsConstants (val), buildState (val), joinTokens (val), settingNameFromRequestDetails (val)
    -- upvalues: Players (val)
    -- types: a1: string, a2: string?, a3: string?, a4: table?, a5: string?, a6: string?
    if a2 ~= nil and a2 ~= "" then
        local requestDetails = if a4 == nil then nil else a4.requestDetails
        local v1 = if type(requestDetails) ~= "table" then nil else requestDetails

        if a1 == OdpAnalyticsConstants.Contexts.GameJoin then
            local universeId = if a4 == nil then nil else a4.universeId

            if universeId == nil or tostring(universeId) == "" then
                universeId = if v1 == nil then nil else v1.universeId
            end

            if universeId ~= nil and tostring(universeId) ~= "" then
                return buildState(
                    a2,
                    a3,
                    joinTokens({universeId, "odp", a5})
                )
            end

            return nil
        end

        if a1 ~= OdpAnalyticsConstants.Contexts.Settings then
            return nil
        end

        local v2 = settingNameFromRequestDetails(v1)

        if v2 == nil then
            return nil
        end

        local v3 = joinTokens({a6, a5})
        local v4 = {}
        local v5 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
        v4[1] = a2
        v4[2] = a3
        v4[3] = v5
        v4[4] = v3

        return (("unlockSetting %* odp %*"):format(v2, (joinTokens(v4))))
    end

    return nil
end

local function createOdpAnalytics(a1, a2)
    -- Line: 127
    -- upvalues: OdpAnalyticsConstants (val), buildState (val), authPageload (val), authButtonClick (val)
    -- upvalues: joinTokens (val), Players (val), authFormInteraction (val), authModalShown (val)
    -- upvalues: buildParentalState (val), authMsgShown (val)
    -- types: a2: string?
    local u5 = if a1 == nil then nil else a1[OdpAnalyticsConstants.AGE_GROUP_KEY]
    local u10 = if a1 == nil then nil else a1[OdpAnalyticsConstants.ASK_COPY_VARIANT_KEY]
    local u15 = if a1 == nil then nil else a1[OdpAnalyticsConstants.PARENT_SUPERVISION_STATE_KEY]
    local u20 = if a1 == nil then nil else a1[OdpAnalyticsConstants.INTRO_COPY_VARIANT_KEY]

    local function agreementState(a1)
        -- Line: 132
        -- upvalues: buildState (upval), a2 (val), u5 (val), u20 (val), OdpAnalyticsConstants (upval)
        -- types: a1: string?
        return buildState(a2, u5, a1 or u20 or OdpAnalyticsConstants.DEFAULT_INTRO_COPY_VARIANT)
    end

    local u35 = if a1 == nil then nil else a1[OdpAnalyticsConstants.PIN_PURPOSE_KEY]
    local v1 = if a1 == nil then nil else a1[OdpAnalyticsConstants.REVERIFY_REASON_KEY]
    local u45 = if v1 == nil then nil else OdpAnalyticsConstants.ReverifyVariants[v1]

    local function pinEntryState(a1)
        -- Line: 145
        -- upvalues: u35 (val), buildState (upval), a2 (val), u5 (val)
        -- types: a1: string?
        return buildState(a2, u5, if u35 == nil then a1 else if u35 ~= "" then if a1 ~= nil then ("%* %*"):format(u35, a1) else u35 else a1)
    end

    return {
        handoffShown = function()
            -- Line: 154
            -- upvalues: authPageload (upval), OdpAnalyticsConstants (upval), buildState (upval), a2 (val), u5 (val)
            authPageload(OdpAnalyticsConstants.Contexts.Handoff, buildState(a2, u5))
        end,
        handoffContinue = function()
            -- Line: 157
            -- upvalues: authButtonClick (upval), OdpAnalyticsConstants (upval), buildState (upval), a2 (val), u5 (val)
            authButtonClick(OdpAnalyticsConstants.Contexts.Handoff, OdpAnalyticsConstants.Buttons.ContinueAsParent, buildState(a2, u5))
        end,
        handoffBack = function()
            -- Line: 164
            -- upvalues: authButtonClick (upval), OdpAnalyticsConstants (upval), buildState (upval), a2 (val), u5 (val)
            authButtonClick(OdpAnalyticsConstants.Contexts.Handoff, OdpAnalyticsConstants.Buttons.Back, buildState(a2, u5))
        end,
        agreementShown = function(a1)
            -- Line: 171
            -- upvalues: authPageload (upval), OdpAnalyticsConstants (upval), a2 (val), u5 (val), u20 (val)
            -- upvalues: joinTokens (upval), Players (upval)
            -- types: a1: string?
            local v1 = authPageload
            local Intro = OdpAnalyticsConstants.Contexts.Intro
            local DEFAULT_INTRO_COPY_VARIANT = a1
                or u20 or OdpAnalyticsConstants.DEFAULT_INTRO_COPY_VARIANT
            local v2 = {}
            local v3 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v2[1] = a2
            v2[2] = u5
            v2[3] = v3
            v2[4] = DEFAULT_INTRO_COPY_VARIANT

            v1(Intro, joinTokens(v2), nil, nil, nil, OdpAnalyticsConstants.AssociatedText.AgreementScreen)
        end,
        agreementContinue = function(a1)
            -- Line: 181
            -- upvalues: authButtonClick (upval), OdpAnalyticsConstants (upval), a2 (val), u5 (val), u20 (val)
            -- upvalues: joinTokens (upval), Players (upval)
            -- types: a1: string?
            local v1 = authButtonClick
            local Intro = OdpAnalyticsConstants.Contexts.Intro
            local Continue = OdpAnalyticsConstants.Buttons.Continue
            local DEFAULT_INTRO_COPY_VARIANT = a1
                or u20 or OdpAnalyticsConstants.DEFAULT_INTRO_COPY_VARIANT
            local v2 = {}
            local v3 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v2[1] = a2
            v2[2] = u5
            v2[3] = v3
            v2[4] = DEFAULT_INTRO_COPY_VARIANT

            v1(Intro, Continue, joinTokens(v2), nil, nil, nil, nil, OdpAnalyticsConstants.AssociatedText.AgreementContinue)
        end,
        agreementBack = function(a1)
            -- Line: 193
            -- upvalues: authButtonClick (upval), OdpAnalyticsConstants (upval), a2 (val), u5 (val), u20 (val)
            -- upvalues: joinTokens (upval), Players (upval)
            -- types: a1: string?
            local v1 = authButtonClick
            local Intro = OdpAnalyticsConstants.Contexts.Intro
            local Back = OdpAnalyticsConstants.Buttons.Back
            local DEFAULT_INTRO_COPY_VARIANT = a1
                or u20 or OdpAnalyticsConstants.DEFAULT_INTRO_COPY_VARIANT
            local v2 = {}
            local v3 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v2[1] = a2
            v2[2] = u5
            v2[3] = v3
            v2[4] = DEFAULT_INTRO_COPY_VARIANT

            v1(Intro, Back, joinTokens(v2), nil, nil, nil, nil, OdpAnalyticsConstants.AssociatedText.AgreementBack)
        end,
        agreementTerms = function(a1)
            -- Line: 205
            -- upvalues: authButtonClick (upval), OdpAnalyticsConstants (upval), a2 (val), u5 (val), u20 (val)
            -- upvalues: joinTokens (upval), Players (upval)
            -- types: a1: string?
            local v1 = authButtonClick
            local Intro = OdpAnalyticsConstants.Contexts.Intro
            local Terms = OdpAnalyticsConstants.Buttons.Terms
            local DEFAULT_INTRO_COPY_VARIANT = a1
                or u20 or OdpAnalyticsConstants.DEFAULT_INTRO_COPY_VARIANT
            local v2 = {}
            local v3 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v2[1] = a2
            v2[2] = u5
            v2[3] = v3
            v2[4] = DEFAULT_INTRO_COPY_VARIANT

            v1(Intro, Terms, joinTokens(v2), nil, nil, nil, nil, OdpAnalyticsConstants.AssociatedText.AgreementTerms)
        end,
        agreementPrivacy = function(a1)
            -- Line: 217
            -- upvalues: authButtonClick (upval), OdpAnalyticsConstants (upval), a2 (val), u5 (val), u20 (val)
            -- upvalues: joinTokens (upval), Players (upval)
            -- types: a1: string?
            local v1 = authButtonClick
            local Intro = OdpAnalyticsConstants.Contexts.Intro
            local Privacy = OdpAnalyticsConstants.Buttons.Privacy
            local DEFAULT_INTRO_COPY_VARIANT = a1
                or u20 or OdpAnalyticsConstants.DEFAULT_INTRO_COPY_VARIANT
            local v2 = {}
            local v3 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v2[1] = a2
            v2[2] = u5
            v2[3] = v3
            v2[4] = DEFAULT_INTRO_COPY_VARIANT

            v1(Intro, Privacy, joinTokens(v2), nil, nil, nil, nil, OdpAnalyticsConstants.AssociatedText.AgreementPrivacy)
        end,
        verificationMethodSelectorShown = function(a1)
            -- Line: 229
            -- upvalues: authPageload (upval), OdpAnalyticsConstants (upval), a2 (val), u5 (val), joinTokens (upval)
            -- upvalues: Players (upval)
            -- types: a1: string?
            local v1 = authPageload
            local VerifyMethod = OdpAnalyticsConstants.Contexts.VerifyMethod
            local v2 = {}
            local v3 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v2[1] = a2
            v2[2] = u5
            v2[3] = v3
            v2[4] = nil

            v1(VerifyMethod, joinTokens(v2), nil, nil, a1, OdpAnalyticsConstants.AssociatedText.VerificationMethodSelector)
        end,
        verificationMethodSelected = function(a1)
            -- Line: 239
            -- upvalues: authFormInteraction (upval), OdpAnalyticsConstants (upval), a2 (val), u5 (val)
            -- upvalues: joinTokens (upval), Players (upval)
            -- types: a1: string
            local v1 = authFormInteraction
            local VerifyMethod = OdpAnalyticsConstants.Contexts.VerifyMethod
            local VerifyMethod_2 = OdpAnalyticsConstants.Fields.VerifyMethod
            local v2 = {}
            local v3 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v2[1] = a2
            v2[2] = u5
            v2[3] = v3
            v2[4] = a1

            v1(VerifyMethod, VerifyMethod_2, joinTokens(v2), nil, nil, OdpAnalyticsConstants.AssociatedText.VerificationMethodOptions)
        end,
        verificationMethodContinue = function(a1)
            -- Line: 249
            -- upvalues: authButtonClick (upval), OdpAnalyticsConstants (upval), a2 (val), u5 (val), joinTokens (upval)
            -- upvalues: Players (upval)
            -- types: a1: string
            local v1 = authButtonClick
            local VerifyMethod = OdpAnalyticsConstants.Contexts.VerifyMethod
            local Continue = OdpAnalyticsConstants.Buttons.Continue
            local v2 = {}
            local v3 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v2[1] = a2
            v2[2] = u5
            v2[3] = v3
            v2[4] = a1

            v1(VerifyMethod, Continue, joinTokens(v2), nil, nil, nil, nil, OdpAnalyticsConstants.AssociatedText.VerificationMethodContinue)
        end,
        verificationMethodBack = function()
            -- Line: 261
            -- upvalues: authButtonClick (upval), OdpAnalyticsConstants (upval), a2 (val), u5 (val), joinTokens (upval)
            -- upvalues: Players (upval)
            local v1 = authButtonClick
            local VerifyMethod = OdpAnalyticsConstants.Contexts.VerifyMethod
            local Back = OdpAnalyticsConstants.Buttons.Back
            local v2 = {}
            local v3 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v2[1] = a2
            v2[2] = u5
            v2[3] = v3
            v2[4] = nil

            v1(VerifyMethod, Back, joinTokens(v2), nil, nil, nil, nil, OdpAnalyticsConstants.AssociatedText.VerificationMethodBack)
        end,
        verificationFailed = function(a1, a2_2)
            -- Line: 273
            -- upvalues: authModalShown (upval), OdpAnalyticsConstants (upval), a2 (val), u5 (val), joinTokens (upval)
            -- upvalues: Players (upval)
            -- types: a1: string, a2_2: string?
            local v1 = authModalShown
            local VerifyMethod = OdpAnalyticsConstants.Contexts.VerifyMethod
            local v2 = {}
            local v3 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v2[1] = a2
            v2[2] = u5
            v2[3] = v3
            v2[4] = a1

            v1(VerifyMethod, joinTokens(v2), OdpAnalyticsConstants.Fields.VerificationFailed, nil, OdpAnalyticsConstants.AssociatedText.VerificationFailed, a2_2)
        end,
        prologueShown = function(a1, a2, a3)
            -- Line: 283
            -- upvalues: OdpAnalyticsConstants (upval), buildParentalState (upval), u5 (val), u10 (val)
            -- upvalues: authModalShown (upval)
            -- types: a1: string, a2: string?, a3: table?
            if a1 ~= OdpAnalyticsConstants.Contexts.GameJoin then
                return
            end

            local v1 = buildParentalState(a1, a2, u5, a3, u10, nil)

            if v1 ~= nil then
                authModalShown(a1, v1, OdpAnalyticsConstants.Fields.AskParent, nil, OdpAnalyticsConstants.AssociatedText.AskParent)
            end
        end,
        prologueButtonClick = function(a1, a2, a3, a4)
            -- Line: 292
            -- upvalues: OdpAnalyticsConstants (upval), buildParentalState (upval), u5 (val), u10 (val), u15 (val)
            -- upvalues: authButtonClick (upval)
            -- types: a1: string, a2: string?, a3: table?, a4: string
            local v1 = a1 == OdpAnalyticsConstants.Contexts.Settings

            if (if a4 ~= "ODP" then
                if a4 ~= "Remote" then
                    if a4 ~= "Cancel" then
                        nil
                    else
                        if not v1 then
                            OdpAnalyticsConstants.Buttons.CancelAskParent
                        else
                            OdpAnalyticsConstants.Buttons.Cancel
                else
                    if not v1 then
                        OdpAnalyticsConstants.Buttons.AskParent
                    else
                        OdpAnalyticsConstants.Buttons.EmailParent
            else
                OdpAnalyticsConstants.Buttons.AskInPerson)
                == nil then
                return
            end

            local AskInPerson_2 = if a4 ~= "ODP" then
                if a4 ~= "Remote" then
                    OdpAnalyticsConstants.AssociatedText.Cancel
                else
                    OdpAnalyticsConstants.AssociatedText.EmailParent
            else
                OdpAnalyticsConstants.AssociatedText.AskInPerson
            local v2 = buildParentalState
            local v3 = if not v1 then nil else if a4 ~= "ODP" then nil else u15
            v2 = v2(a1, a2, u5, a3, if v1 then nil else if a4 == "Cancel" then nil else u10, v3)

            if v2 ~= nil then
                local AskInPerson
                authButtonClick(a1, AskInPerson, v2, nil, nil, nil, nil, AskInPerson_2)
            end
        end,
        remoteRequestSent = function(a1, a2, a3)
            -- Line: 328
            -- upvalues: buildParentalState (upval), u5 (val), authMsgShown (upval), OdpAnalyticsConstants (upval)
            -- types: a1: string?, a2: string?, a3: table?
            if a1 == nil then
                return
            end

            local v1 = buildParentalState(a1, a2, u5, a3, nil, nil)

            if v1 ~= nil then
                authMsgShown(a1, v1, OdpAnalyticsConstants.Fields.RequestSentToast, nil, OdpAnalyticsConstants.AssociatedText.RequestSent)
            end
        end,
        pinEntryShown = function()
            -- Line: 343
            -- upvalues: authPageload (upval), OdpAnalyticsConstants (upval), u35 (val), a2 (val), u5 (val)
            -- upvalues: joinTokens (upval), Players (upval)
            local v1 = authPageload
            local PinEntry = OdpAnalyticsConstants.Contexts.PinEntry
            local v2 = if u35 == nil then nil else if u35 ~= "" then u35 else nil
            local v3 = {}
            local v4 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v3[1] = a2
            v3[2] = u5
            v3[3] = v4
            v3[4] = v2

            v1(PinEntry, joinTokens(v3), nil, nil, nil, if u35 == nil then nil else if u35 == "" then nil else OdpAnalyticsConstants.AssociatedText.PinEntryShown)
        end,
        pinEntryDigitsChanged = function(a1)
            -- Line: 354
            -- upvalues: authFormInteraction (upval), OdpAnalyticsConstants (upval), u35 (val), a2 (val), u5 (val)
            -- upvalues: joinTokens (upval), Players (upval)
            -- types: a1: number
            local v1 = authFormInteraction
            local PinEntry = OdpAnalyticsConstants.Contexts.PinEntry
            local PinEntry_2 = OdpAnalyticsConstants.Fields.PinEntry
            local v2 = tostring(a1)
            local v3 = if u35 == nil then
                v2
            else
                if u35 ~= "" then if v2 ~= nil then ("%* %*"):format(u35, v2) else u35 else v2
            local v4 = {}
            local v5 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v4[1] = a2
            v4[2] = u5
            v4[3] = v5
            v4[4] = v3

            v1(PinEntry, PinEntry_2, joinTokens(v4), nil, nil, OdpAnalyticsConstants.AssociatedText.PinEntry)
        end,
        pinEntryRevealToggled = function(a1)
            -- Line: 364
            -- upvalues: authFormInteraction (upval), OdpAnalyticsConstants (upval), u35 (val), a2 (val), u5 (val)
            -- upvalues: joinTokens (upval), Players (upval)
            -- types: a1: boolean
            local v1 = authFormInteraction
            local PinEntry = OdpAnalyticsConstants.Contexts.PinEntry
            local PinShowToggle = OdpAnalyticsConstants.Fields.PinShowToggle
            local Shown = if not a1 then
                OdpAnalyticsConstants.PinRevealStates.Hidden
            else
                OdpAnalyticsConstants.PinRevealStates.Shown
            local v2 = if u35 == nil then
                Shown
            else
                if u35 ~= "" then
                    if Shown ~= nil then ("%* %*"):format(u35, Shown) else u35
                else
                    Shown
            local v3 = joinTokens
            local v4 = {}
            local v5 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v4[1] = a2
            v4[2] = u5
            v4[3] = v5
            v4[4] = v2
            v3 = v3(v4)

            v1(PinEntry, PinShowToggle, v3, nil, nil, if not a1 then OdpAnalyticsConstants.AssociatedText.PinHideToggle else OdpAnalyticsConstants.AssociatedText.PinShowToggle)
        end,
        pinEntryForgotPin = function()
            -- Line: 375
            -- upvalues: authButtonClick (upval), OdpAnalyticsConstants (upval), u35 (val), a2 (val), u5 (val)
            -- upvalues: joinTokens (upval), Players (upval)
            local v1 = authButtonClick
            local PinEntry = OdpAnalyticsConstants.Contexts.PinEntry
            local ForgotPin = OdpAnalyticsConstants.Buttons.ForgotPin
            local v2 = if u35 == nil then nil else if u35 ~= "" then u35 else nil
            local v3 = {}
            local v4 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v3[1] = a2
            v3[2] = u5
            v3[3] = v4
            v3[4] = v2

            v1(PinEntry, ForgotPin, joinTokens(v3), nil, nil, nil, nil, OdpAnalyticsConstants.AssociatedText.ForgotPin)
        end,
        pinEntryIncorrect = function()
            -- Line: 387
            -- upvalues: authMsgShown (upval), OdpAnalyticsConstants (upval), u35 (val), a2 (val), u5 (val)
            -- upvalues: joinTokens (upval), Players (upval)
            local v1 = authMsgShown
            local PinEntry = OdpAnalyticsConstants.Contexts.PinEntry
            local v2 = if u35 == nil then nil else if u35 ~= "" then u35 else nil
            local v3 = {}
            local v4 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v3[1] = a2
            v3[2] = u5
            v3[3] = v4
            v3[4] = v2

            v1(PinEntry, joinTokens(v3), OdpAnalyticsConstants.Fields.PinIncorrect)
        end,
        reverifyShown = function()
            -- Line: 390
            -- upvalues: u45 (val), authModalShown (upval), OdpAnalyticsConstants (upval), a2 (val), u5 (val)
            -- upvalues: joinTokens (upval), Players (upval)
            if u45 == nil then
                return
            end

            local v1 = authModalShown
            local PinRecovery = OdpAnalyticsConstants.Contexts.PinRecovery
            local v2 = {}
            local v3 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v2[1] = a2
            v2[2] = u5
            v2[3] = v3
            v2[4] = nil

            v1(PinRecovery, joinTokens(v2), u45.field, nil, u45.associatedText)
        end,
        reverifyButtonClick = function(a1)
            -- Line: 402
            -- upvalues: u45 (val), authButtonClick (upval), OdpAnalyticsConstants (upval), a2 (val), u5 (val)
            -- upvalues: joinTokens (upval), Players (upval)
            -- types: a1: string
            local v1

            if (if u45 == nil then nil else u45.buttons[a1]) == nil then
                return
            end

            local v2 = authButtonClick
            local PinRecovery = OdpAnalyticsConstants.Contexts.PinRecovery
            local btn = v1.btn
            local v3 = {}
            local v4 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v3[1] = a2
            v3[2] = u5
            v3[3] = v4
            v3[4] = nil

            v2(PinRecovery, btn, joinTokens(v3), nil, nil, nil, nil, v1.associatedText)
        end,
        reverifyClose = function()
            -- Line: 418
            -- upvalues: u45 (val), authButtonClick (upval), OdpAnalyticsConstants (upval), a2 (val), u5 (val)
            -- upvalues: joinTokens (upval), Players (upval)
            if u45 == nil then
                return
            end

            local v1 = authButtonClick
            local PinRecovery = OdpAnalyticsConstants.Contexts.PinRecovery
            local Close = OdpAnalyticsConstants.Buttons.Close
            local v2 = {}
            local v3 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
            v2[1] = a2
            v2[2] = u5
            v2[3] = v3
            v2[4] = nil

            v1(PinRecovery, Close, joinTokens(v2), nil, nil, nil, nil, OdpAnalyticsConstants.AssociatedText.PinRecoveryClose)
        end,
    }
end

return {
    childUserId = function() -- Line: 54; upvalues: Players (val)
        return (tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0))
    end,
    joinTokens = joinTokens,
    createOdpAnalytics = createOdpAnalytics,
    useOdpAnalytics = function(a1) -- Line: 437; upvalues: React (val), createOdpAnalytics (val)
        return React.useMemo(
            function() -- Line: 438; upvalues: createOdpAnalytics (upval), a1 (val)
                return (createOdpAnalytics(a1.analyticsStrings, a1.analyticsSessionId))
            end,
            {a1.analyticsStrings, a1.analyticsSessionId}
        )
    end,
}