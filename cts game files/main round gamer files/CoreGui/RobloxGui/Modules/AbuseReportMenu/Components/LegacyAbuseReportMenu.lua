-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Components.LegacyAbuseReportMenu
-- Decompile time: 25.07 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local IXPService = game:GetService("IXPService")
local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local SafetyService = game:GetService("SafetyService")
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local CoreScriptsRootProvider = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).CoreScriptsRootProvider
local ReportTypeSelector = require(AbuseReportMenu.Components.ReportTypeSelector)
local Constants = require(AbuseReportMenu.Components.Constants)
local ReportModes = Constants.ReportModes
local ReportTypes = Constants.ReportTypes
local SelectInSceneReportMenu = require(AbuseReportMenu.Components.SelectInSceneReportMenu)
local ReportPersonMenuItemsContainer = require(AbuseReportMenu.Components.Containers.ReportPersonMenuItemsContainer)
local ReportExperienceMenuItemsContainer = require(AbuseReportMenu.Components.Containers.ReportExperienceMenuItemsContainer)
local ReportAnythingAnalytics = require(AbuseReportMenu.ReportAnything.Utility.ReportAnythingAnalytics)
local ReportAbuseAnalytics = require(AbuseReportMenu.Analytics.ReportAbuseAnalytics)
local AnnotationModal = require(AbuseReportMenu.ReportAnything.Components.AnnotationModal)
local ModalBasedSelectorDialogController = require(AbuseReportMenu.Components.ModalBasedSelectorDialogController)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local setTimeout = (require(CorePackages.Packages.LuauPolyfill)).setTimeout
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local useReportAnythingWithScreenshot = require(AbuseReportMenu.Hooks.useReportAnythingWithScreenshot)
local getMenuItemSizings = require(AbuseReportMenu.Utility.getMenuItemSizings)
local analyticsReducer = require(AbuseReportMenu.Reducers.analyticsReducer)
local createCleanup = require(AbuseReportMenu.Components.createCleanup)
local useTokens = Foundation.Hooks.useTokens
local Text = Foundation.Text
local View = Foundation.View
local DsaIllegalContentReporting = require(CorePackages.Workspace.Packages.DsaIllegalContentReporting)
local isShowEUDSAIllegalContentReportingLink = DsaIllegalContentReporting.isShowEUDSAIllegalContentReportingLink
local DSAReportLink = DsaIllegalContentReporting.DSAReportLink
local isShowUKOSAIllegalContentReportingLink = DsaIllegalContentReporting.isShowUKOSAIllegalContentReportingLink
local OSAReportLink = DsaIllegalContentReporting.OSAReportLink
local isShowGenericIllegalContentReportingLink = DsaIllegalContentReporting.isShowGenericIllegalContentReportingLink
local GenericReportLink = DsaIllegalContentReporting.GenericReportLink
local getTakeItDownReportLinkVisibility = DsaIllegalContentReporting.getTakeItDownReportLinkVisibility
local TakeItDownReportLink = DsaIllegalContentReporting.TakeItDownReportLink
local FocusNavigationUtils = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local isAbuseReportMenuOpenCloseSignalEnabled = require(AbuseReportMenu.Flags.isAbuseReportMenuOpenCloseSignalEnabled)
local FIntAbuseReportTabClearCapturedScreenshotOnCloseFixDelay = require(AbuseReportMenu.Flags.FIntAbuseReportTabClearCapturedScreenshotOnCloseFixDelay)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FStringReportMenuIXPLayer = SharedFlags.FStringReportMenuIXPLayer
local FStringSelectInSceneIXPField = SharedFlags.FStringSelectInSceneIXPField
local FFlagHighlightModePreciseSelectionEnabled = SharedFlags.FFlagHighlightModePreciseSelectionEnabled
local FFlagHideShortcutsOnReportDropdown = require(AbuseReportMenu.Flags.FFlagHideShortcutsOnReportDropdown)
local u180 = game:DefineFastFlag("AbuseReportTabClearCapturedScreenshotOnCloseFix", false)
local FFlagMigrateAllOsaMessagingToCentralService = require(CorePackages.Workspace.Packages.SharedFlags).FFlagMigrateAllOsaMessagingToCentralService
local u192 = game:DefineFastFlag("IEMReportScrollingFix", false)
local FFlagReportFocusNavIEMButtons = require(AbuseReportMenu.Flags.FFlagReportFocusNavIEMButtons)
local FFlagIEMTabFocusNav = SharedFlags.FFlagIEMTabFocusNav
local FFlagAddTakeItDownReportLinkToSurfaces = SharedFlags.FFlagAddTakeItDownReportLinkToSurfaces
local isShowSelectInSceneReportMenu = require(AbuseReportMenu.Utility.isShowSelectInSceneReportMenu)
local getHighlightModeVariant = (require(CorePackages.Workspace.Packages.InGameAssetReporting)).getHighlightModeVariant
local SegmentedControl = (require(CorePackages.Packages.UIBlox)).App.Control.SegmentedControl
local u216 = {ReportModes.Classic, ReportModes.SelectInScene}
local u219 = {ReportTypes.Person, ReportTypes.Experience}

local function isInSelectInSceneExperiment()
    -- Line: 98
    -- upvalues: IXPService (val), FStringReportMenuIXPLayer (val), FStringSelectInSceneIXPField (val)
    local success, err = pcall(function()
        -- Line: 100
        -- upvalues: IXPService (upval), FStringReportMenuIXPLayer (upval)
        return IXPService:GetUserLayerVariables(FStringReportMenuIXPLayer)
    end)

    if success and err and err[FStringSelectInSceneIXPField] ~= nil then
        IXPService:LogUserLayerExposure(FStringReportMenuIXPLayer)
        return err[FStringSelectInSceneIXPField]
    end

    return false
end

local function u223(a1)
    -- Line: 112
    -- upvalues: React (val), analyticsReducer (val), Constants (val), u216 (val), u219 (val), createCleanup (val)
    -- upvalues: useReportAnythingWithScreenshot (val), getMenuItemSizings (val), useTokens (val), useLocalization (val)
    -- upvalues: isAbuseReportMenuOpenCloseSignalEnabled (val), SafetyService (val), AnnotationModal (val)
    -- upvalues: ModalBasedSelectorDialogController (val), u180 (val), setTimeout (val), ReportAbuseAnalytics (val)
    -- upvalues: FIntAbuseReportTabClearCapturedScreenshotOnCloseFixDelay (val), Players (val)
    -- upvalues: isShowSelectInSceneReportMenu (val), IXPService (val), FStringReportMenuIXPLayer (val)
    -- upvalues: FStringSelectInSceneIXPField (val), FFlagReportFocusNavIEMButtons (val), GuiService (val)
    -- upvalues: FFlagIEMTabFocusNav (val), FFlagHideShortcutsOnReportDropdown (val), ReportAnythingAnalytics (val)
    -- upvalues: ReportTypes (val), ReportPersonMenuItemsContainer (val), ReportExperienceMenuItemsContainer (val)
    -- upvalues: FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u192 (val), SegmentedControl (val)
    -- upvalues: ReportModes (val), SelectInSceneReportMenu (val), FFlagHighlightModePreciseSelectionEnabled (val)
    -- upvalues: getHighlightModeVariant (val), ReportTypeSelector (val), View (val), Text (val)
    -- upvalues: isShowUKOSAIllegalContentReportingLink (val), FFlagMigrateAllOsaMessagingToCentralService (val)
    -- upvalues: isShowEUDSAIllegalContentReportingLink (val), DSAReportLink (val), OSAReportLink (val)
    -- upvalues: isShowGenericIllegalContentReportingLink (val), GenericReportLink (val)
    -- upvalues: FFlagAddTakeItDownReportLinkToSurfaces (val), getTakeItDownReportLinkVisibility (val)
    -- upvalues: TakeItDownReportLink (val)
    -- types: a1: table
    local v1
    local u4, u5 = React.useState(false)
    local v2, u10 = React.useState(1)
    local u14, u15 = React.useState(1)
    local v3, u20 = React.useState(nil)
    local v4, u25 = React.useState(0)
    local v5, u30 = React.useState(false)
    local v6, u35 = React.useState(false)
    local v7, u40 = React.useState(true)
    local u44 = React.useRef(nil)
    local v8 = React.useRef(nil)
    local v9, u53 = React.useState({width = 0, height = 0})
    local v10 = false

    if v9.width < v9.height then
        v10 = v9.width < 700
    end

    local v11, u67 = React.useReducer(analyticsReducer, Constants.AnalyticsInitialState)
    local v12 = u216[v2]
    local v13 = u219[u14]
    local u94, u95 = useReportAnythingWithScreenshot(
        u4,
        a1.hideReportTab,
        a1.showReportTab,
        (React.useCallback(
            createCleanup(v11, u67, u20, v13),
            {v11, u14}
        ))
    )
    local v14 = getMenuItemSizings()
    local v15 = useTokens()
    local v16 = useLocalization(Constants.localizationKeys)
    local v17 = {u94}

    React.useEffect(
        function()
            -- Line: 143
            -- upvalues: a1 (val), u5 (val), isAbuseReportMenuOpenCloseSignalEnabled (upval), u94 (val)
            -- upvalues: SafetyService (upval), AnnotationModal (upval), ModalBasedSelectorDialogController (upval)
            -- upvalues: u20 (val), u25 (val), u180 (upval), setTimeout (upval), ReportAbuseAnalytics (upval), u95 (val)
            -- upvalues: Constants (upval), FIntAbuseReportTabClearCapturedScreenshotOnCloseFixDelay (upval)
            a1.registerOnReportTabDisplayed(function()
                -- Line: 144
                -- upvalues: u5 (upval), isAbuseReportMenuOpenCloseSignalEnabled (upval), u94 (upval)
                -- upvalues: SafetyService (upval)
                u5(true)

                if isAbuseReportMenuOpenCloseSignalEnabled() and u94.screenshotContentId ~= "" then
                    SafetyService:ReportMenuTabOpen()
                end
            end)

            a1.registerOnReportTabHidden(function()
                -- Line: 153
                -- upvalues: u5 (upval), AnnotationModal (upval), ModalBasedSelectorDialogController (upval)
                -- upvalues: isAbuseReportMenuOpenCloseSignalEnabled (upval), SafetyService (upval)
                u5(false)
                AnnotationModal.unmountAnnotationPage()
                ModalBasedSelectorDialogController.unmountModalSelector()

                if isAbuseReportMenuOpenCloseSignalEnabled() then
                    SafetyService:ReportMenuTabClose()
                end
            end)

            a1.registerSetNextPlayerToReport(function(a1) -- Line: 162; upvalues: u20 (upval); types: a1: userdata
                u20(a1)
            end)

            a1.registerOnMenuWidthChange(function(a1) -- Line: 165; upvalues: u25 (upval)
                u25(a1)
            end)

            a1.registerOnSettingsHidden(function()
                -- Line: 168
                -- upvalues: u180 (upval), setTimeout (upval), ReportAbuseAnalytics (upval), u95 (upval)
                -- upvalues: Constants (upval), FIntAbuseReportTabClearCapturedScreenshotOnCloseFixDelay (upval)
                if u180 then
                    setTimeout(
                        function()
                            -- Line: 175
                            -- upvalues: ReportAbuseAnalytics (upval), u95 (upval), Constants (upval)
                            if ReportAbuseAnalytics:getAbuseReportSessionEntryPoint() ~= "" then
                                return
                            end

                            u95({type = Constants.ReportAnythingActions.ClearAll})
                        end,
                        FIntAbuseReportTabClearCapturedScreenshotOnCloseFixDelay
                    )
                    return
                end

                if ReportAbuseAnalytics:getAbuseReportSessionEntryPoint() == "" then
                    u95({type = Constants.ReportAnythingActions.ClearAll})
                end
            end)
        end,
        v17
    )

    v17 = {u4}
    React.useEffect(
        function() -- Line: 193; upvalues: u4 (val), u15 (val), u10 (val), u35 (val), Players (upval), u30 (val)
            if not u4 then
                u15(0)
                u10(1)
                u35(false)

                return
            end

            if #Players:GetPlayers() <= 1 then
                u30(true)
                u15(2)

                return
            end

            u15(1)
            u30(false)
        end,
        v17
    )

    v17 = {u4, v4}
    React.useEffect(
        function()
            -- Line: 213
            -- upvalues: u4 (val), u67 (val), Constants (upval), ReportAbuseAnalytics (upval)
            -- upvalues: isShowSelectInSceneReportMenu (upval), IXPService (upval), FStringReportMenuIXPLayer (upval)
            -- upvalues: FStringSelectInSceneIXPField (upval), u35 (val), u53 (val)
            if u4 then
                u67({
                    type = Constants.AnalyticsActions.SetMenuOpenedTimestamp,
                    timestamp = math.floor((workspace:GetServerTimeNow()) * 1000),
                })

                ReportAbuseAnalytics:startAbuseReportSession("ReportPage")

                if isShowSelectInSceneReportMenu(u67) then
                    local v1
                    local success, err = pcall(function()
                        -- Line: 100
                        -- upvalues: IXPService (upval), FStringReportMenuIXPLayer (upval)
                        return IXPService:GetUserLayerVariables(FStringReportMenuIXPLayer)
                    end)

                    if not success or not err then
                        v1 = false
                    elseif err[FStringSelectInSceneIXPField] ~= nil then
                        IXPService:LogUserLayerExposure(FStringReportMenuIXPLayer)

                        v1 = err[FStringSelectInSceneIXPField]
                    else
                        v1 = false
                    end

                    if v1 then
                        u35(true)
                    end
                end
            end

            local CurrentCamera = game.Workspace.CurrentCamera

            if CurrentCamera ~= nil then
                local ViewportSize = CurrentCamera.ViewportSize
                u53({width = ViewportSize.X, height = ViewportSize.Y})

                u67({
                    type = Constants.AnalyticsActions.SetViewportInformation,
                    viewportSizeX = ViewportSize.X,
                    viewportSizeY = ViewportSize.Y,
                })
            end
        end,
        v17
    )

    if FFlagReportFocusNavIEMButtons then
        local useEffect_4 = React.useEffect
        v17 = {u4, a1.getSettingsHubRef}

        useEffect_4(
            function() -- Line: 247; upvalues: u4 (val), a1 (val), GuiService (upval), u40 (val)
                if not u4 then
                    return
                end

                local function isMenuSelected() -- Line: 252; upvalues: a1 (upval), GuiService (upval)
                    local getSettingsHubRef = a1.getSettingsHubRef
                    local v1 = getSettingsHubRef and getSettingsHubRef()
                    local MenuContainer = v1 and v1.MenuContainer
                    local v2 = false

                    if GuiService.SelectedCoreObject ~= nil then
                        v2 = false

                        if MenuContainer ~= nil then
                            v2 = GuiService.SelectedCoreObject:IsDescendantOf(MenuContainer)
                        end
                    end

                    return v2
                end

                local v1 = u40
                local getSettingsHubRef = a1.getSettingsHubRef
                local v2 = getSettingsHubRef and getSettingsHubRef()
                local MenuContainer = v2 and v2.MenuContainer
                local v3 = false

                if GuiService.SelectedCoreObject ~= nil then
                    v3 = false

                    if MenuContainer ~= nil then
                        v3 = GuiService.SelectedCoreObject:IsDescendantOf(MenuContainer)
                    end
                end

                v1(not v3)

                local u37 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
                    -- Line: 263
                    -- upvalues: u40 (upval), a1 (upval), GuiService (upval)
                    local v1 = u40
                    local getSettingsHubRef = a1.getSettingsHubRef
                    local v2 = getSettingsHubRef and getSettingsHubRef()
                    local MenuContainer = v2 and v2.MenuContainer
                    local v3 = false

                    if GuiService.SelectedCoreObject ~= nil then
                        v3 = false

                        if MenuContainer ~= nil then
                            v3 = GuiService.SelectedCoreObject:IsDescendantOf(MenuContainer)
                        end
                    end

                    v1(not v3)
                end)

                return function() -- Line: 267; upvalues: u37 (val)
                    u37:Disconnect()
                end
            end,
            v17
        )
    end

    if FFlagIEMTabFocusNav then
        local useEffect_5 = React.useEffect
        v17 = {u4, u44, a1.setFirstSelectableObjects, v6}

        useEffect_5(
            function() -- Line: 275; upvalues: u4 (val), u44 (val), a1 (val)
                if not u4 then
                    return
                end

                local v1 = nil

                if u44.current and u44.current.tabRefs then
                    v1 = {
                        u44.current.tabRefs[1].current:FindFirstChild("Tab"),
                        (u44.current.tabRefs[2].current:FindFirstChild("Tab")),
                    }
                end

                if a1.setFirstSelectableObjects and v1 then
                    a1.setFirstSelectableObjects(v1)
                end
            end,
            v17
        )
    end

    if not u4 then
        return nil
    end

    local v18 = nil
    local v19 = {onReportComplete = a1.onReportComplete}
    v19.onDropdownMenuOpenChange = if not FFlagHideShortcutsOnReportDropdown then
        nil
    else
        a1.onDropdownMenuOpenChange
    v19.reportAnythingAnalytics = ReportAnythingAnalytics
    v19.reportAnythingState = u94
    v19.reportAnythingDispatch = u95
    v19.hideReportTab = a1.hideReportTab
    v19.isReportTabVisible = u4
    v19.showReportSentPage = a1.showReportSentPage
    v19.analyticsState = v11
    v19.analyticsDispatch = u67
    v19.preselectedPlayer = v3
    v19.setPreselectedPlayer = u20
    v19.menuWidth = v4
    v19.viewportDimension = v9
    v19.setLastSelectableObjects = if not FFlagReportFocusNavIEMButtons then
        nil
    else
        a1.setLastSelectableObjects

    if v13 == ReportTypes.Person then
        v18 = React.createElement(
            ReportPersonMenuItemsContainer,
            {utilityProps = v19, isSmallPortraitViewport = v10}
        )
    elseif v13 == ReportTypes.Experience then
        v18 = React.createElement(
            ReportExperienceMenuItemsContainer,
            {utilityProps = v19, isSmallPortraitViewport = v10}
        )
    end

    local createElement_3 = React.createElement
    local v20 = {
        BackgroundTransparency = 1,
        ref = v8,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        Position = UDim2.new(0, 0, 0, v14.TopPadding),
    }
    local v21 = {}
    local createElement_4 = React.createElement
    local v22 = {surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.RouterView}
    v22.frameProps = {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y}
    v22.isIsolated = if not u192 then true else nil
    v22.isAutoFocusRoot = if not FFlagReportFocusNavIEMButtons then true else v7
    v22.shouldRestoreFocus = not FFlagReportFocusNavIEMButtons
    local v23 = {}
    local AbuseReportMenuPlaceholderFrame = Constants.AbuseReportMenuPlaceholderFrame
    local createElement_5 = React.createElement
    local v24 = {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1)}
    local v25 = {}
    local createElement_6 = React.createElement
    local v26 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
    }
    local v27 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                HorizontalAlignment = 0,
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 12),
            }
        ),
    }
    local createElement_8 = React.createElement
    local v28 = {
        PaddingTop = UDim.new(0, v14.ItemPadding),
        PaddingBottom = UDim.new(0, v14.ItemPadding),
    }
    v27.Padding = createElement_8("UIPadding", v28)

    if not v6 then
        v1 = nil
    else
        v1 = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 0,
                AutomaticSize = Enum.AutomaticSize.XY,
                Position = UDim2.new(0.5, 0, 0, 0),
                AnchorPoint = Vector2.new(0.5, 0),
            },
            {
                SelectInSceneToggle = React.createElement(
                    SegmentedControl,
                    {
                        onTabActivated = function(a1) -- Line: 379; upvalues: u10 (val)
                            u10(a1)
                        end,
                        selectedTabIndex = v2,
                        tabs = {{tabName = v16.BuildAReport}, {tabName = v16.SelectInScene}},
                        width = UDim.new(0, v4),
                        ref = if not FFlagIEMTabFocusNav then nil else u44,
                    }
                ),
            }
        )
    end

    v27.SelectInSceneToggleFrame = v1

    if v12 == ReportModes.SelectInScene then
        v1 = React.createElement(
            SelectInSceneReportMenu,
            {
                hideReportTab = a1.hideReportTab,
                variant = if not FFlagHighlightModePreciseSelectionEnabled then nil else getHighlightModeVariant(),
            }
        )
    elseif v12 ~= ReportModes.Classic then
        v1 = nil
    else
        local createElement_12 = React.createElement
        v28 = {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, 0, 0, 0),
        }
        local v29 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, v14.ItemPadding),
                }
            ),
        }
        v29.ReportTypeSelector = React.createElement(
            ReportTypeSelector,
            {
                layoutOrder = 0,
                label = v16.ReportType,
                abuseType = v16[u219[u14]],
                utilityProps = v19,
                isSelectionDisabled = v5,
                menuWidth = v4,
                isSmallPortraitViewport = v10,
                onClickLeft = function()
                    -- Line: 422
                    -- upvalues: u95 (val), Constants (upval), u67 (val), u15 (val), u14 (val), u219 (upval)
                    u95({type = Constants.ReportAnythingActions.ClearAnnotationFlowProperties})
                    u67({type = Constants.AnalyticsActions.IncrementExperiencePersonChanged})
                    u15((u14 - 1 - 1) % #u219 + 1)
                end,
                onClickRight = function()
                    -- Line: 432
                    -- upvalues: u95 (val), Constants (upval), u67 (val), u15 (val), u14 (val), u219 (upval)
                    u95({type = Constants.ReportAnythingActions.ClearAnnotationFlowProperties})
                    u67({type = Constants.AnalyticsActions.IncrementExperiencePersonChanged})
                    u15((u14 - 1 + 1) % #u219 + 1)
                end,
            }
        )
        v29.MenuItemsContainer = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, 0, 0, 0),
            },
            {MenuItems = v18}
        )
        local createElement_16 = React.createElement
        local v30 = {}
        local createElement_17 = React.createElement
        local v31 = {
            Divider = React.createElement(
                View,
                {tag = "size-full-0 stroke-muted padding-top-medium", LayoutOrder = 1}
            ),
        }
        local createElement_18 = React.createElement
        local v32 = {TextWrapped = true, tag = "auto-xy", LayoutOrder = 2}
        local FooterInformation2 = if not isShowUKOSAIllegalContentReportingLink() then
            v16.FooterInformation1
        else
            v16.FooterInformation2
        v32.Text = FooterInformation2
        v32.fontStyle = v15.Typography.BodySmall
        v32.textStyle = v15.Color.Content.Muted
        v32.TextXAlignment = Enum.TextXAlignment.Left
        v31.InfoText = createElement_18(Text, v32)
        v30.TextFrame = createElement_17(
            View,
            {tag = "size-full col align-x-left gap-small padding-top-medium"},
            v31
        )
        v29.FooterFrame = createElement_16(
            View,
            {tag = "size-full-0 auto-y", LayoutOrder = 2},
            v30
        )
        v29.DSALinkFrame = if FFlagMigrateAllOsaMessagingToCentralService
            or not isShowEUDSAIllegalContentReportingLink() then
            nil
        else
            React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 3,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, 0, 0, 0),
                },
                {DSALink = React.createElement(DSAReportLink)}
            )
        v29.OSALinkFrame = if FFlagMigrateAllOsaMessagingToCentralService
            or not isShowUKOSAIllegalContentReportingLink() then
            nil
        else
            React.createElement(
                View,
                {tag = "size-full-0 auto-y", LayoutOrder = 3},
                {OSALink = React.createElement(OSAReportLink)}
            )
        v29.GenericIllegalContentReportLink = if not FFlagMigrateAllOsaMessagingToCentralService
            or not isShowGenericIllegalContentReportingLink() then
            nil
        else
            React.createElement(
                View,
                {tag = "size-full-0 auto-y", LayoutOrder = 3},
                React.createElement(GenericReportLink)
            )
        v29.TakeItDownReportLink = if not FFlagAddTakeItDownReportLinkToSurfaces
            or not getTakeItDownReportLinkVisibility() then
            nil
        else
            React.createElement(
                TakeItDownReportLink,
                {layoutOrder = 4}
            )
        v1 = createElement_12("Frame", v28, v29)
    end

    v27.Menu = v1
    v25.MenuLayoutFrame = createElement_6("Frame", v26, v27)
    v23[AbuseReportMenuPlaceholderFrame] = (createElement_5("Frame", v24, v25))
    v21.FocusNavigationCoreScriptsWrapper = createElement_4(FocusRoot, v22, v23)

    return createElement_3("Frame", v20, v21)
end

return function(a1)
    -- Line: 516
    -- upvalues: Localization (val), LocalizationService (val), React (val), CoreScriptsRootProvider (val)
    -- upvalues: LocalizationProvider (val), Constants (val), u223 (val)
    -- types: a1: table
    local v1 = Localization.new(LocalizationService.RobloxLocaleId)
    local createElement = React.createElement
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {}
    v3[Constants.LegacyAbuseReportMenuRootName] = (React.createElement(u223, a1))
    v2.LocalizationProvider = createElement_2(
        LocalizationProvider,
        {localization = v1},
        v3
    )

    return createElement(
        CoreScriptsRootProvider,
        {},
        v2
    )
end