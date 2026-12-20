-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Party.PartyMic
-- Decompile time: 3.26 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local CrossExperienceVoice = require(CorePackages.Workspace.Packages.CrossExperienceVoice)
local GetFFlagEnableCrossExpVoice = (require(CorePackages.Workspace.Packages.SharedFlags)).GetFFlagEnableCrossExpVoice
local FFlagKeepSideSheetOpenBesideMenu = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagKeepSideSheetOpenBesideMenu
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local Service = require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local PartyMicIcon = require(Chrome.Integrations.Party.PartyMicIcon)
local Constants = require(Chrome.Integrations.Party.Constants)
local Signal = require(CorePackages.Workspace.Packages.AppCommonLib).Signal
local MappedSignal = ChromeUtils.MappedSignal
local default = CrossExperienceVoice.CrossExperienceVoiceManager.default
local u68 = nil
local u69 = false
local u71 = Signal.new()
local u73 = Signal.new()

u71:connect(function(a1) -- Line: 30; upvalues: u68 (ref)
    u68 = a1
end)

u73:connect(function(a1) -- Line: 34; upvalues: u69 (ref)
    u69 = a1
end)

local v1 = MappedSignal.new(
    u71,
    function() -- Line: 38; upvalues: u69 (ref), u68 (ref)
        return u69 and u68 == false
    end
)
local v2 = nil

if GetFFlagEnableCrossExpVoice() then
    v2 = Service:register({
        label = "CoreScripts.TopBar.Mic",
        id = Constants.TOGGLE_MIC_INTEGRATION_ID,
        sideSheetPlacement = SideSheetPlacement.Unibar,
        sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.CloseSheet,
        isActivated = v1,
        activated = function() -- Line: 51; upvalues: Players (val), u69 (ref), u68 (ref), default (val)
            local UserId = Players and Players.LocalPlayer and Players.LocalPlayer.UserId
                or -1

            if UserId ~= -1 and u69 and u68 ~= nil then
                if u68 then
                    default:unmuteVoiceParticipant(UserId)
                    return
                end

                default:muteVoiceParticipant(UserId)
            end
        end,
        components = {
            Icon = function() -- Line: 62; upvalues: PartyMicIcon (val), u71 (val), u73 (val)
                return PartyMicIcon({isLocalPlayerMutedSignal = u71, isVoiceConnectedSignal = u73})
            end,
        },
        initialAvailability = Service.AvailabilitySignal.Unavailable,
    })
end

return v2