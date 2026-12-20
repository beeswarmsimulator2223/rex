-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ResetCharacter
-- Decompile time: 13.52 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local CoreGui = game:GetService("CoreGui")
local ContextActionService = game:GetService("ContextActionService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local Utility = require(RobloxGui.Modules.Settings.Utility)
local Cryo = require(CorePackages.Packages.Cryo)
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local ReactFocusNavigation = require(CorePackages.Packages.ReactFocusNavigation)
local useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject
local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local Input = Responsive.Input
local useLastInput = Responsive.useLastInput
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local Foundation = require(CorePackages.Packages.Foundation)
local u97 = require(CorePackages.Workspace.Packages.Chrome).Enabled()
local Service = if not u97 then nil else require(RobloxGui.Modules.Chrome.Service)
local Constants = if not u97 then
    nil
else
    require(RobloxGui.Modules.Chrome.ChromeShared.Unibar.Constants)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)

;(RobloxGui:WaitForChild("Modules")):WaitForChild("TenFootInterface")

local FFlagResponsiveUnitsDeprecateTenFoot = SharedFlags.FFlagResponsiveUnitsDeprecateTenFoot
local u139 = require(RobloxGui.Modules.TenFootInterface):IsEnabled()

if u139 then
    u139 = not FFlagResponsiveUnitsDeprecateTenFoot
end

local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagChromeShortcutRemoveLeaveOnRespawnPage = SharedFlags.FFlagChromeShortcutRemoveLeaveOnRespawnPage
local FFlagRespawnActionChromeShortcutTelemetry = require(RobloxGui.Modules.Chrome.Flags.FFlagRespawnActionChromeShortcutTelemetry)
local Constants_2 = require(((RobloxGui.Modules:WaitForChild("InGameMenu")):WaitForChild("Resources")):WaitForChild("Constants"))
local u172 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
local FoundationProvider = Foundation.FoundationProvider
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local Text = Foundation.Text
local View = Foundation.View

local function ResetCharacterButtonsContainer(a1)
    -- Line: 78
    -- upvalues: React (val), useLastInput (val), useFocusGuiObject (val), useLocalization (val), Constants_2 (val)
    -- upvalues: Input (val), Utility (val), View (val), u139 (val), Text (val), Button (val), InputSize (val)
    -- upvalues: ButtonVariant (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local u6 = useLastInput()
    local u8 = useFocusGuiObject()
    local v1 = useLocalization({
        ConfirmResetCharacter = Constants_2.ConfirmResetCharacterLocalizedKey,
        ResetCharacter = Constants_2.RespawnLocalizedKey,
        DontResetCharacter = Constants_2.DontResetCharacterLocalizedKey,
    })
    local v2 = {u6, u8}

    React.useEffect(
        function() -- Line: 90; upvalues: u6 (val), Input (upval), u8 (val), u4 (val)
            if u6 ~= Input.Touch then
                u8(u4.current)
                return
            end

            u8(nil)
        end,
        v2
    )

    return React.createElement(
        View,
        {
            tag = "size-full-0 auto-y col",
            Position = UDim2.new(0, 0, 0, if not u139 then 0 else 100),
        },
        {
            ResetCharacterText = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    Text = v1.ConfirmResetCharacter,
                    Size = UDim2.new(1, 0, 0, if not Utility:IsSmallTouchScreen() then 200 else 100),
                    tag = {
                        ["text-wrap"] = true,
                        ["text-heading-medium"] = not Utility:IsSmallTouchScreen() and not u139,
                        ["text-heading-small"] = Utility:IsSmallTouchScreen(),
                        ["text-heading-large"] = u139,
                    },
                }
            ),
            ButtonsContainer = React.createElement(
                View,
                {LayoutOrder = 2, tag = "size-full-0 auto-y row align-x-center gap-xlarge wrap"},
                {
                    ResetCharacterButton = React.createElement(
                        Button,
                        {
                            LayoutOrder = 1,
                            text = v1.ResetCharacter,
                            size = InputSize.Large,
                            variant = ButtonVariant.SoftEmphasis,
                            width = UDim.new(0, if not u139 then 200 else 300),
                            ref = u4,
                            onActivated = a1.onResetFunction,
                        }
                    ),
                    DontResetCharacterButton = React.createElement(
                        Button,
                        {
                            LayoutOrder = 2,
                            text = v1.DontResetCharacter,
                            size = InputSize.Large,
                            variant = ButtonVariant.Subtle,
                            width = UDim.new(0, if not u139 then 200 else 300),
                            onActivated = React.useCallback(
                                function() -- Line: 98; upvalues: a1 (val), Utility (upval)
                                    a1.dontResetCharFromButton(Utility:IsUsingGamepad())
                                end,
                                {Utility, a1.dontResetCharFromButton}
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

local function ResetCharacterContainer(a1)
    -- Line: 142
    -- upvalues: Localization (val), LocalizationService (val), React (val), LocalizationProvider (val)
    -- upvalues: FoundationProvider (val), Foundation (val), ReactFocusNavigation (val), u172 (val)
    -- upvalues: ResetCharacterButtonsContainer (val)
    -- types: a1: table
    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {
            FoundationProvider = React.createElement(
                FoundationProvider,
                {colorMode = Foundation.Enums.ColorMode.Dark},
                {
                    FocusNavigationProvider = React.createElement(
                        ReactFocusNavigation.FocusNavigationContext.Provider,
                        {value = u172},
                        {
                            ResetCharacterButtonsContainer = React.createElement(ResetCharacterButtonsContainer, a1),
                        }
                    ),
                }
            ),
        }
    )
end

local u232 = (function()
    -- Line: 160
    -- upvalues: RobloxGui (val), RbxAnalyticsService (val), Constants_2 (val), Players (val)
    -- upvalues: FFlagRespawnActionChromeShortcutTelemetry (val), Cryo (val), AvatarEditorService (val)
    -- upvalues: FFlagEnableConsoleExpControls (val), ReactRoblox (val), React (val), ResetCharacterContainer (val)
    local u8 = require(RobloxGui.Modules.Settings.SettingsPageFactory):CreateNewPage()

    function u8.DontResetCharFunc(a1)
        -- Line: 164
        -- upvalues: RbxAnalyticsService (upval), Constants_2 (upval), u8 (val)
        RbxAnalyticsService:SetRBXEventStream(
            Constants_2.AnalyticsTargetName,
            Constants_2.AnalyticsInGameMenuName,
            Constants_2.AnalyticsRespawnCharacterName,
            {
                confirmed = Constants_2.AnalyticsCancelledName,
                universeid = tostring(game.GameId),
            }
        )

        if u8.HubRef then
            u8.HubRef:PopMenu(a1, true)
        end
    end

    function u8.DontResetCharFromHotkey(a1, a2, a3) -- Line: 172; upvalues: u8 (val)
        if a2 == Enum.UserInputState.Begin then
            local v1 = true

            if a3.UserInputType ~= Enum.UserInputType.Gamepad1 then
                v1 = true

                if a3.UserInputType ~= Enum.UserInputType.Gamepad2 then
                    v1 = true

                    if a3.UserInputType ~= Enum.UserInputType.Gamepad3 then
                        v1 = a3.UserInputType == Enum.UserInputType.Gamepad4
                    end
                end
            end

            u8.DontResetCharFunc(v1)
        end
    end

    function u8.DontResetCharFromButton(a1) -- Line: 180; upvalues: u8 (val)
        u8.DontResetCharFunc(a1)
    end

    u8.TabHeader = nil
    u8.Page.Name = "ResetCharacter"
    u8.ShouldShowBottomBar = false
    u8.ShouldShowHubBar = false

    local function u17(a1)
        -- Line: 193
        -- upvalues: Players (upval), Constants_2 (upval), FFlagRespawnActionChromeShortcutTelemetry (upval)
        -- upvalues: Cryo (upval), RbxAnalyticsService (upval)
        -- types: a1: table?
        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer then
            local Character = LocalPlayer.Character

            if Character then
                local Humanoid = Character:FindFirstChild("Humanoid")

                if Humanoid then
                    Humanoid.Health = 0
                end
            end
        end

        local v1 = {confirmed = Constants_2.AnalyticsConfirmedName}
        v1.universeid = tostring(game.GameId)

        if FFlagRespawnActionChromeShortcutTelemetry
            and a1
            and type(a1) == "table"
            and a1.resetTelemetryFields then
            v1 = Cryo.Dictionary.join(v1, a1.resetTelemetryFields)
        end

        RbxAnalyticsService:SetRBXEventStream(Constants_2.AnalyticsTargetName, Constants_2.AnalyticsInGameMenuName, Constants_2.AnalyticsRespawnCharacterName, v1)
        RbxAnalyticsService:ReportCounter("InGameMenu-ResetCharacter")
    end

    u8.ResetBindable = true

    local function u19(a1)
        -- Line: 216
        -- upvalues: AvatarEditorService (upval), u8 (val), u17 (val)
        -- types: a1: table?
        AvatarEditorService:BustAvatarFetchCache()

        if u8.ResetBindable == true then
            u17(a1)
        elseif u8.ResetBindable then
            u8.ResetBindable:Fire()
        end

        if u8.HubRef then
            u8.HubRef:SetVisibility(false, true)
        end
    end

    if FFlagEnableConsoleExpControls then
        u8.ResetFunction = u19
    end

    function u8.RenderPage()
        -- Line: 233
        -- upvalues: u8 (val), ReactRoblox (upval), React (upval), ResetCharacterContainer (upval), u19 (val)
        u8.PageRoot = ReactRoblox.createRoot(u8.Page)
        u8.PageRoot:render(
            (React.createElement(
                ResetCharacterContainer,
                {onResetFunction = u19, dontResetCharFromButton = u8.DontResetCharFromButton}
            ))
        )
    end

    function u8.UnmountPage() -- Line: 241; upvalues: u8 (val)
        if u8.PageRoot then
            u8.PageRoot:unmount()
        end
    end

    u8.Page.Size = UDim2.new(1, 0, 0, 0)

    return u8
end)()
local u233 = false

u232.Displayed.Event:connect(function()
    -- Line: 257
    -- upvalues: u233 (ref), u232 (ref), FFlagEnableConsoleExpControls (val), u97 (val)
    -- upvalues: FFlagChromeShortcutRemoveLeaveOnRespawnPage (val), Service (val), Constants (val)
    -- upvalues: ContextActionService (val)
    u233 = true
    u232.RenderPage()

    if not FFlagEnableConsoleExpControls then
        ContextActionService:BindCoreAction("ResetCharacterAction", u232.DontResetCharFromHotkey, false, Enum.KeyCode.ButtonB)
        return
    end

    if not u97 then
        return
    end

    if FFlagChromeShortcutRemoveLeaveOnRespawnPage then
        Service:setShortcutBar(Constants.TILTMENU_RESPAWN_DIALOG_SHORTCUTBAR_ID)
        return
    end

    Service:setShortcutBar(Constants.TILTMENU_DIALOG_SHORTCUTBAR_ID)
end)

u232.Hidden.Event:connect(function() -- Line: 273; upvalues: u233 (ref), u232 (ref), ContextActionService (val)
    u233 = false
    u232.UnmountPage()
    ContextActionService:UnbindCoreAction("ResetCharacterAction")
end)

function u232.SetResetCallback(a1, a2) -- Line: 279; upvalues: u233 (ref), u232 (ref)
    if a2 == false and u233 then
        u232.HubRef:PopMenu(nil, true)
    end

    u232.ResetBindable = a2
end

return u232