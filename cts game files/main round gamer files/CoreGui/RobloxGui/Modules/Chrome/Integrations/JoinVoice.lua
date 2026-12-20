-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.JoinVoice
-- Decompile time: 10.94 ms

local Chrome = script:FindFirstAncestor("Chrome")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)
local Foundation = require(CorePackages.Packages.Foundation)
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local Constants = require(RobloxGui.Modules.VoiceChat.Constants)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local CommonFtuxTooltip = require(Chrome.Integrations.CommonFtuxTooltip)
local Constants_2 = require(Chrome.ChromeShared.Unibar.Constants)
local isVoiceChatSupported = require(Chrome.Integrations.isVoiceChatSupported)
local VOICE_JOIN_PROGRESS = Constants.VOICE_JOIN_PROGRESS
local PromptType = require(RobloxGui.Modules.VoiceChatPrompt.PromptType)
local observeCurrentContextId = require(CorePackages.Workspace.Packages.CrossExperience).Utils.observeCurrentContextId
local GetIcon = require(CorePackages.Workspace.Packages.VoiceChat).Utils.GetIcon
local CONTEXT_ID = require(CorePackages.Workspace.Packages.CrossExperience).Constants.AUDIO_FOCUS_MANAGEMENT.CEV.CONTEXT_ID
local GetFFlagIntegratePhoneUpsellJoinVoice = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagIntegratePhoneUpsellJoinVoice
local FFlagKeepSideSheetOpenBesideMenu = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagKeepSideSheetOpenBesideMenu
local GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice
local FFlagProactiveVoiceRestrictionsUFR = require(CorePackages.Workspace.Packages.SharedFlags).FFlagProactiveVoiceRestrictionsUFR
local FFlagAgeCheckJoinIntentUnmutes = require(CorePackages.Workspace.Packages.SharedFlags).FFlagAgeCheckJoinIntentUnmutes
local FFlagTokenizeUnibarConstantsWithStyleProvider = require(Chrome.ChromeShared.Flags).FFlagTokenizeUnibarConstantsWithStyleProvider
local u128 = game:DefineFastFlag("CheckShouldShowJoinVoiceInEvent", false)
local u134 = game:DefineFastFlag("ReplaceJoinVoiceIconToMuted", false)
local u140 = game:DefineFastInt("JoinVoiceFtuxShowDelayMs", 1000)
local u146 = game:DefineFastInt("JoinVoiceFtuxDismissDelayMs", 5000)
local u152 = game:DefineFastInt("UnibarJoinVoiceTooltipPriority", 1000)
local u158 = game:DefineFastFlag("EnableChromeJoinVoiceTooltip", false)
local Service = require(Chrome.Service)
local UnibarStyle = require(CorePackages.Workspace.Packages.Chrome).UnibarStyle
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local u177 = false
local u178 = false
local Unavailable = Service.AvailabilitySignal.Unavailable

function getShouldShowJoinVoiceTooltip() -- Line: 54; upvalues: default (val), u178 (ref)
    local v1 = default:FetchAgeVerificationOverlay()
    local showJoinVoiceUpsellTooltip = not u178 and v1 and v1.showJoinVoiceUpsellTooltip
    u178 = true

    return showJoinVoiceUpsellTooltip
end

local v1 = {
    id = "join_voice",
    label = "CoreScripts.TopBar.JoinVoice",
    initialAvailability = Service.AvailabilitySignal.Unavailable,
    sideSheetPlacement = SideSheetPlacement.Unibar,
    sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.CloseSheet,
    activated = function()
        -- Line: 70
        -- upvalues: FFlagProactiveVoiceRestrictionsUFR (val), default (val)
        -- upvalues: GetFFlagIntegratePhoneUpsellJoinVoice (val), RobloxGui (val), Constants (val)
        if FFlagProactiveVoiceRestrictionsUFR and default:GetVoiceRestrictionState(false) ~= "normal" then
            return
        end

        default.pendingConnectionSource = Constants.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
        default:JoinVoice(if not GetFFlagIntegratePhoneUpsellJoinVoice() then nil else require(RobloxGui.Modules.Settings.SettingsHub))
    end,
    components = {
        Icon = function()
            -- Line: 84
            -- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), Constants_2 (val)
            -- upvalues: u134 (val), GetIcon (val), u158 (val), React (val), Foundation (val), CommonIcon (val)
            -- upvalues: CommonFtuxTooltip (val), u152 (val), u140 (val), u146 (val), default (val), Constants (val)
            local ICON_SIZE = if not FFlagTokenizeUnibarConstantsWithStyleProvider then
                Constants_2.ICON_SIZE
            else
                UnibarStyle.use().ICON_SIZE
            local v1 = "icons/controls/publicAudioJoin"

            if u134 then
                v1 = GetIcon("Muted", "MicLight")
            end

            if u158 then
                return React.createElement(
                    Foundation.View,
                    {Size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE)},
                    {
                        Icon = CommonIcon(v1),
                        Tooltip = CommonFtuxTooltip({
                            id = "JOIN_VOICE",
                            dismissOnOutsideInput = true,
                            headerKey = "CoreScripts.FTUX.Heading.JoinVoice",
                            bodyKey = "CoreScripts.FTUX.Label.JoinVoiceDescription",
                            priority = u152,
                            isIconVisible = getShouldShowJoinVoiceTooltip(),
                            showDelay = u140,
                            dismissDelay = u146,
                            onDismissed = function() -- Line: 112; upvalues: default (upval), Constants (upval)
                                pcall(function() -- Line: 113; upvalues: default (upval), Constants (upval)
                                    default:RecordUserSeenModal(Constants.MODAL_IDS.IN_EXP_JOIN_VOICE_UPSELL)
                                end)
                            end,
                        }),
                    }
                )
            end

            return (CommonIcon(v1))
        end,
    },
}
local u216 = Service:register(v1)

if GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice() then
    return u216
end

local function setAvailability(a1)
    -- Line: 131
    -- upvalues: FFlagProactiveVoiceRestrictionsUFR (val), default (val), u216 (ref), Unavailable (ref), u177 (ref)
    -- upvalues: Service (val)
    -- types: a1: number
    if FFlagProactiveVoiceRestrictionsUFR and default:GetVoiceRestrictionState(false) ~= "normal" then
        u216.availability:unavailable()
        return
    end

    Unavailable = a1

    if not u177 then
        if a1 == Service.AvailabilitySignal.Available then
            u216.availability:available()
            return
        end

        if a1 == Service.AvailabilitySignal.Unavailable then
            u216.availability:unavailable()
        end
    end
end

local function HideOrShowJoinVoiceButton(a1)
    -- Line: 146
    -- upvalues: FFlagProactiveVoiceRestrictionsUFR (val), default (val), u216 (ref), VOICE_JOIN_PROGRESS (val)
    -- upvalues: u128 (val), setAvailability (val), Service (val), Constants (val), PromptType (val)
    if FFlagProactiveVoiceRestrictionsUFR and default:GetVoiceRestrictionState(false) ~= "normal" then
        u216.availability:unavailable()
        return
    end

    if a1 ~= VOICE_JOIN_PROGRESS.Suspended then
        if a1 == VOICE_JOIN_PROGRESS.Joined then
            setAvailability(Service.AvailabilitySignal.Unavailable)

            if default.inExpUpsellEntrypoint == Constants.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE then
                default:ToggleMic()
                default:showPrompt(PromptType.VoiceConsentAcceptedToast)
            end
        end

        return
    end

    if u128 and not default:ShouldShowJoinVoice() then
        if a1 == VOICE_JOIN_PROGRESS.Joined then
            setAvailability(Service.AvailabilitySignal.Unavailable)

            if default.inExpUpsellEntrypoint == Constants.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE then
                default:ToggleMic()
                default:showPrompt(PromptType.VoiceConsentAcceptedToast)
            end
        end

        return
    end

    setAvailability(Service.AvailabilitySignal.Available)
end

if FFlagProactiveVoiceRestrictionsUFR then
    v1 = Signals.createEffect(function(a1) -- Line: 167; upvalues: default (val), u216 (ref)
        if default:GetVoiceRestrictionState(a1) ~= "normal" then
            u216.availability:unavailable()
        end
    end)
    script.Destroying:Once(v1)
end

observeCurrentContextId(function(a1)
    -- Line: 175
    -- upvalues: CONTEXT_ID (val), u177 (ref), Unavailable (ref), u216 (ref), setAvailability (val)
    local v1 = a1 == CONTEXT_ID

    if u177 ~= v1 then
        if v1 then
            Unavailable = u216.availability:get()
            u216.availability:unavailable()

            return
        end

        setAvailability(Unavailable)
    end
end)

if FFlagAgeCheckJoinIntentUnmutes then
    default.ageCheckEndedWithoutVoice.Event:Connect(function()
        -- Line: 189
        -- upvalues: setAvailability (val), Service (val)
        setAvailability(Service.AvailabilitySignal.Unavailable)
    end)
end

if isVoiceChatSupported() then
    if not GetFFlagIntegratePhoneUpsellJoinVoice() then
        if default:ShouldShowJoinVoice() then
            setAvailability(Service.AvailabilitySignal.Available)
        end

        default.VoiceJoinProgressChanged.Event:Connect(HideOrShowJoinVoiceButton)
    else
        task.spawn(function()
            -- Line: 196
            -- upvalues: default (val), setAvailability (val), Service (val), HideOrShowJoinVoiceButton (val)
            if default:ShouldShowJoinVoice() then
                setAvailability(Service.AvailabilitySignal.Available)
            end

            default.VoiceJoinProgressChanged.Event:Connect(HideOrShowJoinVoiceButton)
        end)
    end
end

return u216