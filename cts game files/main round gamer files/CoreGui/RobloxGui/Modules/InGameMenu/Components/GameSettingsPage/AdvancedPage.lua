-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.AdvancedPage
-- Decompile time: 9.90 ms

local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local CorePackages = game:GetService("CorePackages")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local PropertyChangedSignal = UserGameSettings:GetPropertyChangedSignal("OnScreenProfilerEnabled")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local UIBlox = InGameMenuDependencies.UIBlox
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Foundation = require(CorePackages.Packages.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local withCursorMigration = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.withSelectionCursorProvider
else
    Foundation.UNSTABLE.withCursorMigration
local CursorType = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.CursorKind
else
    Foundation.Enums.CursorType
local DevConsoleMaster = require(CoreGui.RobloxGui.Modules.DevConsoleMaster)
local Parent = script.Parent.Parent.Parent
local Divider = require(Parent.Components.Divider)
local ExternalEventConnection = require(Parent.Utility.ExternalEventConnection)
local Page = require(script.Parent.Parent.Page)
local CategoryHeader = require(script.Parent.CategoryHeader)
local ToggleEntry = require(script.Parent.ToggleEntry)
local VersionReporter = require(script.Parent.VersionReporter)
local CloseMenu = require(Parent.Thunks.CloseMenu)
local FocusHandler = require(script.Parent.Parent.Connection.FocusHandler)
local withLocalization = require(Parent.Localization.withLocalization)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)
local Flags = Parent.Flags
local GetFFlagIGMGamepadSelectionHistory = require(Flags.GetFFlagIGMGamepadSelectionHistory)
local v1 = Roact.PureComponent:extend("AdvancedPage")
local strictInterface = t.strictInterface
local v2 = {canCaptureFocus = t.boolean, closeMenu = t.callback, pageTitle = t.string}
v2.currentPage = GetFFlagIGMGamepadSelectionHistory() and t.string or nil
v2.currentZone = GetFFlagIGMGamepadSelectionHistory() and t.optional(t.number) or nil
v1.validateProps = strictInterface(v2)

function v1.init(a1) -- Line: 62; upvalues: UserGameSettings (val), Roact (val)
    a1:setState({
        microProfilerEnabled = UserGameSettings.OnScreenProfilerEnabled,
        performanceStatsEnabled = UserGameSettings.PerformanceStatsVisible,
    })

    a1.backButtonRef = Roact.createRef()
    a1.performanceToggleRef = Roact.createRef()
end

if not GetFFlagIGMGamepadSelectionHistory() then
    function v1.didUpdate(a1, a2) -- Line: 73; upvalues: GuiService (val)
        if a1.props.canCaptureFocus and not a2.canCaptureFocus then
            GuiService.SelectedCoreObject = a1.performanceToggleRef:getValue()
        end
    end
end

function v1.renderWithSelectionCursor(a1, a2)
    -- Line: 80
    -- upvalues: withFoundationOrUIBloxStyle (val), Roact (val), Page (val), GetFFlagIGMGamepadSelectionHistory (val)
    -- upvalues: FocusHandler (val), Constants (val), GuiService (val), CategoryHeader (val), ToggleEntry (val)
    -- upvalues: UserGameSettings (val), SendAnalytics (val), withLocalization (val), normalizeFontFace (val)
    -- upvalues: CursorType (val), DevConsoleMaster (val), Divider (val), VersionReporter (val)
    -- upvalues: ExternalEventConnection (val), PropertyChangedSignal (val)
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 81
            return {
                Tokens = a1,
                Theme = {
                    TextEmphasis = {
                        Color = a1.Color.Content.Emphasis.Color3,
                        Transparency = a1.Color.Content.Emphasis.Transparency,
                    },
                },
                Font = {
                    BaseSize = 1,
                    Header2 = {
                        Font = a1.Typography.TitleLarge.Font,
                        RelativeSize = a1.Typography.TitleLarge.FontSize,
                    },
                },
            }
        end,
        function(a1_2)
            -- Line: 98
            -- upvalues: Roact (upval), Page (upval), a1 (val), GetFFlagIGMGamepadSelectionHistory (upval)
            -- upvalues: FocusHandler (upval), Constants (upval), GuiService (upval), CategoryHeader (upval)
            -- upvalues: ToggleEntry (upval), UserGameSettings (upval), SendAnalytics (upval), withLocalization (upval)
            -- upvalues: normalizeFontFace (upval), a2 (val), CursorType (upval), DevConsoleMaster (upval)
            -- upvalues: Divider (upval), VersionReporter (upval), ExternalEventConnection (upval)
            -- upvalues: PropertyChangedSignal (upval)
            local v1
            local createElement = Roact.createElement
            local v2 = Page
            local v3 = {
                zIndex = 2,
                pageTitle = a1.props.pageTitle,
                position = a1.props.position,
                buttonRef = a1.backButtonRef,
                NextSelectionDown = a1.performanceToggleRef,
            }
            local v4 = {}

            if not GetFFlagIGMGamepadSelectionHistory() then
                v1 = nil
            else
                local createElement_2 = Roact.createElement
                local v5 = FocusHandler
                local v6 = {isFocused = a1.props.canCaptureFocus}
                local v7 = true

                if a1.props.currentPage == Constants.advancedSettingsPageKey then
                    v7 = a1.props.currentZone == 0
                end

                v6.shouldForgetPreviousSelection = v7

                function v6.didFocus(a1_2) -- Line: 111; upvalues: GuiService (upval), a1 (upval)
                    GuiService.SelectedCoreObject = a1_2 or a1.performanceToggleRef:getValue()
                end

                v1 = createElement_2(v5, v6) or nil
            end

            v4.FocusHandler = v1
            v4.Layout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                }
            )
            v4.AdvancedHeader = Roact.createElement(
                CategoryHeader,
                {
                    LayoutOrder = 1,
                    localizationKey = "CoreScripts.InGameMenu.GameSettings.AdvancedSettingsTitle",
                }
            )
            v4.PerformanceStats = Roact.createElement(
                ToggleEntry,
                {
                    LayoutOrder = 2,
                    labelKey = "CoreScripts.InGameMenu.GameSettings.ShowPerfStats",
                    checked = a1.state.performanceStatsEnabled,
                    onToggled = function()
                        -- Line: 129
                        -- upvalues: UserGameSettings (upval), SendAnalytics (upval), Constants (upval)
                        UserGameSettings.PerformanceStatsVisible = not UserGameSettings.PerformanceStatsVisible
                        SendAnalytics(
                            Constants.AnalyticsSettingsChangeName,
                            nil,
                            {},
                            true
                        )
                    end,
                    buttonRef = a1.performanceToggleRef,
                    NextSelectionUp = a1.backButtonRef,
                }
            )
            v4.MicroProfiler = Roact.createElement(
                ToggleEntry,
                {
                    LayoutOrder = 3,
                    labelKey = "CoreScripts.InGameMenu.GameSettings.ShowMicroProfiler",
                    checked = a1.state.microProfilerEnabled,
                    onToggled = function()
                        -- Line: 140
                        -- upvalues: UserGameSettings (upval), SendAnalytics (upval), Constants (upval)
                        UserGameSettings.OnScreenProfilerEnabled = not UserGameSettings.OnScreenProfilerEnabled
                        SendAnalytics(
                            Constants.AnalyticsSettingsChangeName,
                            nil,
                            {},
                            true
                        )
                    end,
                }
            )
            v4.DeveloperConsole = withLocalization({text = "CoreScripts.InGameMenu.GameSettings.DeveloperConsole"})(function(a1_3)
                -- Line: 147
                -- upvalues: Roact (upval), a1_2 (val), normalizeFontFace (upval), a2 (upval), CursorType (upval)
                -- upvalues: DevConsoleMaster (upval), a1 (upval)
                local createElement = Roact.createElement
                local v1 = {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 54),
                    Text = a1_3.text,
                    TextColor3 = a1_2.Theme.TextEmphasis.Color,
                    FontFace = normalizeFontFace(a1_2.Tokens.Typography.TitleLarge.Font),
                    TextSize = a1_2.Font.Header2.RelativeSize * a1_2.Font.BaseSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    LayoutOrder = 4,
                    SelectionImageObject = a2(CursorType.Square),
                }

                v1[Roact.Event.Activated] = function() -- Line: 158; upvalues: DevConsoleMaster (upval), a1 (upval)
                    DevConsoleMaster:SetVisibility(true)
                    a1.props.closeMenu()
                end

                return createElement(
                    "TextButton",
                    v1,
                    {
                        Padding = Roact.createElement(
                            "UIPadding",
                            {PaddingLeft = UDim.new(0, 24)}
                        ),
                    }
                )
            end)
            v4.Divider = Roact.createElement(
                Divider,
                {LayoutOrder = 5, Size = UDim2.new(1, -24, 0, 1)}
            )
            v4.VersionReporter = Roact.createElement(
                VersionReporter,
                {LayoutOrder = 6}
            )
            v4.MicroProfilerVisibilityListener = Roact.createElement(
                ExternalEventConnection,
                {
                    event = PropertyChangedSignal,
                    callback = function() -- Line: 178; upvalues: a1 (upval), UserGameSettings (upval)
                        a1:setState({microProfilerEnabled = UserGameSettings.OnScreenProfilerEnabled})
                    end,
                }
            )
            v4.PerformanceStatsVisibilityListener = Roact.createElement(
                ExternalEventConnection,
                {
                    event = UserGameSettings.PerformanceStatsVisibleChanged,
                    callback = function() -- Line: 186; upvalues: a1 (upval), UserGameSettings (upval)
                        a1:setState({performanceStatsEnabled = UserGameSettings.PerformanceStatsVisible})
                    end,
                }
            )

            return createElement(v2, v3, v4)
        end
    )
end

function v1.render(a1) -- Line: 196; upvalues: withCursorMigration (val)
    return withCursorMigration(function(a1_2) -- Line: 197; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

return RoactRodux.UNSTABLE_connect2(
    function(a1) -- Line: 202; upvalues: Constants (val), GetFFlagIGMGamepadSelectionHistory (val)
        local v1 = false

        if a1.menuPage == "AdvancedGameSettings" then
            v1 = false

            if a1.displayOptions.inputType == Constants.InputType.Gamepad then
                v1 = not a1.respawn.dialogOpen and a1.currentZone == 1
            end
        end

        local currentZone = nil

        if GetFFlagIGMGamepadSelectionHistory() then
            currentZone = a1.currentZone
        end

        local v2 = {canCaptureFocus = v1}
        v2.currentPage = GetFFlagIGMGamepadSelectionHistory() and a1.menuPage or nil
        v2.currentZone = currentZone

        return v2
    end,
    function(a1) -- Line: 218; upvalues: CloseMenu (val)
        return {
            closeMenu = function() -- Line: 220; upvalues: a1 (val), CloseMenu (upval)
                a1(CloseMenu)
            end,
        }
    end
)(v1)