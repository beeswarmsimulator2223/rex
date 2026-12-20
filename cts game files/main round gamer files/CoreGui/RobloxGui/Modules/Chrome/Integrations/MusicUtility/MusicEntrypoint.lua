-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.MusicUtility.MusicEntrypoint
-- Decompile time: 6.30 ms

local Chrome_2 = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local Chrome = require(CorePackages.Workspace.Packages.Chrome)
local FFlagKeepSideSheetOpenBesideMenu = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagKeepSideSheetOpenBesideMenu
local SideSheetOpenBehavior = Chrome.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome.Enums.SideSheetPlacement
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local Songbird = require(CorePackages.Workspace.Packages.Songbird)
local Service = require(Chrome_2.Service)
local Constants = require(Chrome_2.Integrations.MusicUtility.Constants)
local CommonIcon = require(Chrome_2.Integrations.CommonIcon)
local WindowSizeSignal = require(Chrome_2.ChromeShared.Service.WindowSizeSignal)
local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local MappedSignal = (require(Chrome_2.ChromeShared.Service.ChromeUtils)).MappedSignal
local MUSIC_WINDOW_MAX_SIZE = Constants.MUSIC_WINDOW_MAX_SIZE
local useSignalState = SignalsReact.useSignalState
local u84 = WindowSizeSignal.new(MUSIC_WINDOW_MAX_SIZE.X, MUSIC_WINDOW_MAX_SIZE.Y)
local u90 = MappedSignal.new(
    Service:onIntegrationStatusChanged(),
    function() -- Line: 31; upvalues: Service (val)
        return Service:isWindowOpen("music_entrypoint")
    end
)
local u93, u94 = Signals.createSignal(false)

local function focusMusicWindow() -- Line: 37; upvalues: GuiService (val), u94 (val)
    GuiService:SetMenuIsOpen(true, "music_entrypoint")
    u94(true)
end

local function unfocusMusicWindow() -- Line: 42; upvalues: u94 (val), GuiService (val)
    u94(false)
    GuiService:SetMenuIsOpen(false, "music_entrypoint")
end

return Service:register({
    id = "music_entrypoint",
    draggable = true,
    cachePosition = true,
    label = "CoreScripts.TopBar.Music",
    initialAvailability = Service.AvailabilitySignal.Available,
    sideSheetPlacement = SideSheetPlacement.BelowFold,
    sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.CloseSheet,
    windowSize = u84,
    activated = function() -- Line: 56; upvalues: Responsive (val), Chrome (val), focusMusicWindow (val), u90 (val), Service (val)
        if (Responsive.GetInputModeStore(false).getLastInputType(false))
            ~= Responsive.Input.Directional then
            Service:toggleWindow("music_entrypoint")
            return
        end

        Chrome.FocusUtils.FocusOffChrome(focusMusicWindow)

        if u90:get() then
            return
        end

        Service:toggleWindow("music_entrypoint")
    end,
    isActivated = u90,
    components = {
        Icon = function(a1) -- Line: 74; upvalues: CommonIcon (val), u90 (val)
            return CommonIcon("icons/common/music", "icons/common/musicFilled_medium", u90)
        end,
        Window = function()
            -- Line: 77
            -- upvalues: useSignalState (val), u93 (val), React (val), Foundation (val), u84 (val), Songbird (val)
            -- upvalues: u94 (val), GuiService (val), Service (val), unfocusMusicWindow (val)
            return React.createElement(
                Foundation.View,
                {
                    tag = "auto-xy",
                    onAbsoluteSizeChanged = function(a1) -- Line: 82; upvalues: u84 (upval); types: a1: userdata
                        u84:requestSize(a1.AbsoluteSize.X, a1.AbsoluteSize.Y)
                    end,
                },
                {
                    ChromeWindowWrapper = React.createElement(
                        Songbird.ChromeWindowWrapper,
                        {
                            isFocused = useSignalState(u93),
                            onClose = function() -- Line: 88; upvalues: u94 (upval), GuiService (upval), Service (upval)
                                u94(false)
                                GuiService:SetMenuIsOpen(false, "music_entrypoint")
                                Service:toggleWindow("music_entrypoint")
                            end,
                            onUnfocus = unfocusMusicWindow,
                        }
                    ),
                }
            )
        end,
    },
})