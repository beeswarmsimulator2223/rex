-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.App.App
-- Decompile time: 34.41 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local FFlagCapturesInExpUseMomentsCreation = require(Parent_2.Flags.FFlagCapturesInExpUseMomentsCreation)
local AppStorageService = game:GetService("AppStorageService")
local CaptureService = game:GetService("CaptureService")
local LocalizationService = game:GetService("LocalizationService")
local NotificationService = game:GetService("NotificationService")
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local AppCommonLib = require(Parent.AppCommonLib)
local CapturesCommon = require(Parent.CapturesCommon)
local Dash = require(Parent.Dash)
local MomentsCreationFlow = if FFlagCapturesInExpUseMomentsCreation then
    nil
else
    require(Parent.MomentsCreationFlow)
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local Rodux = require(Parent.Rodux)
local Signal = AppCommonLib.Signal
local AnalyticsService = require(Parent_2.Analytics.AnalyticsService)
local CaptureManagerScreen = require(Parent_2.Components.CaptureManager.CaptureManagerScreen)
local CaptureOverlay = require(Parent_2.Components.CoreUI.CaptureOverlay)
local MomentsCreationFlowScreen = require(Parent_2.Components.MomentsCreationFlow.MomentsCreationFlowScreen)
local CapturesActivated = require(Parent_2.Actions.CapturesActivated)
local CapturesCoreGuiDisabled = require(Parent_2.Actions.CapturesCoreGuiDisabled)
local CapturesCoreGuiEnabled = require(Parent_2.Actions.CapturesCoreGuiEnabled)
local CapturesCoreUI = require(Parent_2.Components.CoreUI.CapturesCoreUI)
local CapturesDeactivated = require(Parent_2.Actions.CapturesDeactivated)
local CaptureServicePrompts = require(Parent_2.Components.CaptureService.CaptureServicePrompts)
local CapturesPage = require(Parent_2.Components.CoreUI.CapturesPage)
local CapturesPolicy = require(Parent_2.App.CapturesPolicy)
local CarouselScreen = require(Parent_2.Components.CapturesCarousel.CarouselScreen)
local Constants = require(Parent_2.Constants)
local EventNames = require(Parent_2.Analytics.EventNames)
local getLocalUserId = require(Parent_2.Utils.getLocalUserId)
local GetLatestCaptureStore = require(Parent_2.Stores.GetLatestCaptureStore)
local getUserIdsFromString = require(Parent_2.Utils.getUserIdsFromString)
local installReducer = require(Parent_2.installReducer)
local makeCaptureSavedHandler = require(Parent_2.Utils.makeCaptureSavedHandler)
local makeVideoCaptureInProgressHandler = require(Parent_2.Utils.makeVideoCaptureInProgressHandler)
local makeWrapWithProviders = require(Parent_2.Utils.makeWrapWithProviders)
local MenuClosed = require(Parent_2.Actions.MenuClosed)
local MenuOpened = require(Parent_2.Actions.MenuOpened)
local MomentsCreationFlowClosed = require(Parent_2.Actions.MomentsCreationFlowClosed)
local Networking = require(Parent_2.App.Networking)
local onToggleActivation = require(Parent_2.Utils.onToggleActivation)
local onViewportSizeChanged = CapturesCommon.Utils.onViewportSizeChanged
local CheckMomentsEligibility = require(Parent_2.Thunks.CheckMomentsEligibility)
local RetrieveCaptures = require(Parent_2.Thunks.RetrieveCaptures)
local ScreenSize = require(Parent_2.installReducer.ScreenSize)
local ScreenSizeChanged = require(Parent_2.Actions.ScreenSizeChanged)
local ServerType = require(Parent_2.installReducer.ServerType)
local ServerTypeDetected = require(Parent_2.Actions.ServerTypeDetected)
local setupFireEvent = require(Parent_2.Analytics.setupFireEvent)
local TakeCapture = require(Parent_2.Thunks.TakeCapture)

require(Parent_2.Types)

local FFlagCapturesVideoCaptureTriggerHandlerEnabled = require(Parent_2.Flags.FFlagCapturesVideoCaptureTriggerHandlerEnabled)
local FFlagCapturesControlsGalleryButton = require(Parent_2.Flags.FFlagCapturesControlsGalleryButton)
local FFlagCreateMomentsToast = require(Parent_2.Flags.FFlagCreateMomentsToast)
local FFlagCapturesInExpLazyMomentsEligibility = require(Parent_2.Flags.FFlagCapturesInExpLazyMomentsEligibility)
local FFlagMomentsCaptureEndIxpEnabled = require(Parent_2.Flags.FFlagMomentsCaptureEndIxpEnabled)
local FFlagCapturesInExpReportMomentsCreationUI = require(Parent_2.Flags.FFlagCapturesInExpReportMomentsCreationUI)
local FIntCapturesCoreGuiEventsPerMyriad = require(Parent_2.Flags.FIntCapturesCoreGuiEventsPerMyriad)
local EngineFeature = game:GetEngineFeature("SSUIMetaLua")

return {
    createApp = function(a1)
        -- Line: 95
        -- upvalues: Dash (val), AnalyticsService (val), AppStorageService (val), CaptureService (val)
        -- upvalues: LocalizationService (val), NotificationService (val), Players (val), RbxAnalyticsService (val)
        -- upvalues: RobloxReplicatedStorage (val), StarterGui (val), setupFireEvent (val), Constants (val)
        -- upvalues: getLocalUserId (val), installReducer (val), Networking (val), ScreenSize (val), ServerType (val)
        -- upvalues: MomentsCreationFlow (val), Rodux (val), RetrieveCaptures (val)
        -- upvalues: FFlagCapturesInExpLazyMomentsEligibility (val), FFlagCreateMomentsToast (val)
        -- upvalues: FFlagMomentsCaptureEndIxpEnabled (val), CheckMomentsEligibility (val)
        -- upvalues: makeCaptureSavedHandler (val), FFlagCapturesVideoCaptureTriggerHandlerEnabled (val)
        -- upvalues: makeVideoCaptureInProgressHandler (val), getUserIdsFromString (val), CapturesActivated (val)
        -- upvalues: CapturesDeactivated (val), ServerTypeDetected (val), MenuClosed (val), MenuOpened (val)
        -- upvalues: FFlagCapturesControlsGalleryButton (val), GetLatestCaptureStore (val), TakeCapture (val)
        -- upvalues: FIntCapturesCoreGuiEventsPerMyriad (val), EventNames (val), CapturesCoreGuiEnabled (val)
        -- upvalues: CapturesCoreGuiDisabled (val), Signal (val), EngineFeature (val)
        -- upvalues: FFlagCapturesInExpReportMomentsCreationUI (val), onViewportSizeChanged (val)
        -- upvalues: ScreenSizeChanged (val), onToggleActivation (val), makeWrapWithProviders (val)
        -- upvalues: CapturesPolicy (val), Roact (val), FFlagCapturesInExpUseMomentsCreation (val), Parent (val)
        -- upvalues: MomentsCreationFlowClosed (val), React (val), CaptureManagerScreen (val), CaptureOverlay (val)
        -- upvalues: CarouselScreen (val), CaptureServicePrompts (val), CapturesCoreUI (val), CapturesPage (val)
        -- upvalues: MomentsCreationFlowScreen (val)
        local u1 = {}
        local u15 = Dash.join(
            {
                AnalyticsService = AnalyticsService,
                AppStorageService = AppStorageService,
                CaptureService = CaptureService,
                LocalizationService = LocalizationService,
                NotificationService = NotificationService,
                Players = Players,
                RbxAnalyticsService = RbxAnalyticsService,
                RobloxReplicatedStorage = RobloxReplicatedStorage,
                StarterGui = StarterGui,
            },
            a1
        )
        local u46 = setupFireEvent({
            analytics = u15.AnalyticsService,
            infoForAllEvents = {
                isUnder13 = if not u15.Players.LocalPlayer then
                    nil
                else
                    u15.Players.LocalPlayer:GetUnder13(),
                pid = tostring(game.PlaceId),
                source = Constants.AnalyticsSource,
                uid = getLocalUserId(u15.Players),
                universeId = tostring(game.GameId),
            },
        })
        local v1 = {}
        v1[Constants.RoduxKey] = (installReducer())
        v1.NetworkStatus = Networking.RoduxNetworking.installReducer()
        v1.ScreenSize = ScreenSize
        v1.ServerType = ServerType
        v1.ShareLinks = Networking.ShareLinksRodux.installReducer()

        if MomentsCreationFlow then
            v1[MomentsCreationFlow.Constants.RoduxKey] = (MomentsCreationFlow.installReducer())
        end

        u1._store = Rodux.Store.new(
            Rodux.combineReducers(v1),
            {},
            {Rodux.thunkMiddleware}
        )
        u1._store:dispatch((RetrieveCaptures()))

        if not FFlagCapturesInExpLazyMomentsEligibility then
            if FFlagCreateMomentsToast or FFlagMomentsCaptureEndIxpEnabled then
                u1._store:dispatch((CheckMomentsEligibility(game.GameId)))
            end
        end

        u15.CaptureService.CaptureSavedInternal:Connect((makeCaptureSavedHandler(u1._store, u15, u46)))

        if FFlagCapturesVideoCaptureTriggerHandlerEnabled then
            u15.CaptureService.VideoCaptureInProgress:Connect((makeVideoCaptureInProgressHandler(u1._store, u15, u46)))
        end

        u15.AppStorageService:WhenLoaded(function()
            -- Line: 156
            -- upvalues: u15 (val), Constants (upval), getUserIdsFromString (upval), getLocalUserId (upval), u1 (val)
            -- upvalues: CapturesActivated (upval), CapturesDeactivated (upval)
            local success, err = pcall(function() -- Line: 157; upvalues: u15 (upval), Constants (upval)
                return u15.AppStorageService:GetItem(Constants.CapturesActiveLocalStorageKey)
            end)

            if success and err ~= "" then
                if (getUserIdsFromString(err))[getLocalUserId(u15.Players) or ""] then
                    u1._store:dispatch((CapturesActivated()))
                    return
                end

                u1._store:dispatch((CapturesDeactivated()))
            end
        end)

        task.spawn(function() -- Line: 172; upvalues: u15 (val), u1 (val), ServerTypeDetected (upval)
            local success, err = pcall(function() -- Line: 173; upvalues: u15 (upval)
                return u15.RobloxReplicatedStorage:WaitForChild("GetServerType", (1 / 0)):InvokeServer()
            end)

            if success then
                u1._store:dispatch((ServerTypeDetected(err)))
            end
        end)

        function u1.closeMenu() -- Line: 182; upvalues: u1 (val), MenuClosed (upval)
            u1._store:dispatch((MenuClosed()))
        end

        function u1.openMenu()
            -- Line: 186
            -- upvalues: u1 (val), MenuOpened (upval), FFlagCapturesControlsGalleryButton (upval)
            -- upvalues: GetLatestCaptureStore (upval)
            u1._store:dispatch((MenuOpened()))

            if FFlagCapturesControlsGalleryButton then
                GetLatestCaptureStore(false).clearLatestCapture()
            end
        end

        function u1.takeCapture(a1) -- Line: 194; upvalues: u1 (val), TakeCapture (upval)
            u1._store:dispatch((TakeCapture(a1)))
        end

        local function maybeSendCoreGuiEvent(a1, a2)
            -- Line: 198
            -- upvalues: FIntCapturesCoreGuiEventsPerMyriad (upval), u46 (val), EventNames (upval)
            -- types: a1: boolean, a2: boolean
            if FIntCapturesCoreGuiEventsPerMyriad == 0 then
                return
            end

            local v1 = Random.new():NextInteger(1, 10000)

            if FIntCapturesCoreGuiEventsPerMyriad <= v1 then
                return
            end

            if a2 then
                u46(
                    EventNames.CapturesCoreGuiEnabled,
                    {allTypeChanged = a1}
                )
                return
            end

            u46(
                EventNames.CapturesCoreGuiDisabled,
                {allTypeChanged = a1}
            )
        end

        u15.StarterGui.CoreGuiChangedSignal:Connect(function(a1, a2)
            -- Line: 215
            -- upvalues: maybeSendCoreGuiEvent (val), u1 (val), CapturesCoreGuiEnabled (upval)
            -- upvalues: CapturesCoreGuiDisabled (upval)
            local v1 = true

            if a1 ~= Enum.CoreGuiType.All then
                v1 = a1 == Enum.CoreGuiType.Captures
            end

            if not v1 then
                return
            end

            maybeSendCoreGuiEvent(a1 == Enum.CoreGuiType.All, a2)

            if a2 then
                u1._store:dispatch((CapturesCoreGuiEnabled()))
                return
            end

            u1._store:dispatch((CapturesCoreGuiDisabled()))
        end)

        if not u15.StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Captures) then
            u1._store:dispatch((CapturesCoreGuiDisabled()))
        else
            u1._store:dispatch((CapturesCoreGuiEnabled()))
        end

        u1.onIsActiveChanged = Signal.new()

        function u1.getIsActive() -- Line: 239; upvalues: u1 (val), Constants (upval)
            return (u1._store:getState())[Constants.RoduxKey].IsActive or false
        end

        u1._store.changed:connect(function(a1, a2)
            -- Line: 243
            -- upvalues: Constants (upval), u15 (val), getUserIdsFromString (upval), getLocalUserId (upval)
            -- upvalues: Dash (upval), u1 (val)
            local IsActive_2 = a2[Constants.RoduxKey].IsActive
            local IsActive = a1[Constants.RoduxKey].IsActive

            if IsActive ~= IsActive_2 then
                pcall(function()
                    -- Line: 248
                    -- upvalues: u15 (upval), Constants (upval), getUserIdsFromString (upval), getLocalUserId (upval)
                    -- upvalues: IsActive (val), Dash (upval)
                    local Item = u15.AppStorageService:GetItem(Constants.CapturesActiveLocalStorageKey)
                    local v1 = getUserIdsFromString(Item)
                    local v2 = getLocalUserId(u15.Players) or ""

                    if not IsActive then
                        v1[v2] = nil
                    else
                        v1[v2] = true
                    end

                    local v3 = table.concat(Dash.keys(v1), ",")
                    u15.AppStorageService:SetItem(Constants.CapturesActiveLocalStorageKey, v3)
                    u15.AppStorageService:Flush()
                end)

                u1.onIsActiveChanged:fire(IsActive)
            end
        end)

        if EngineFeature then
            pcall(function()
                -- Line: 269
                -- upvalues: u15 (val), u1 (val), Constants (upval), FFlagCapturesInExpReportMomentsCreationUI (upval)
                local SafetyService = u15.SafetyService

                if not SafetyService then
                    SafetyService = game:GetService("SafetyService")
                end

                u1._store.changed:connect(function(a1, a2)
                    -- Line: 271
                    -- upvalues: Constants (upval), FFlagCapturesInExpReportMomentsCreationUI (upval)
                    -- upvalues: SafetyService (val)
                    local v1 = a1[Constants.RoduxKey]
                    local v2 = a2[Constants.RoduxKey]
                    local IsMenuOpen = v2.IsMenuOpen or v2.Carousel and v2.Carousel.IsOpen
                    local IsMenuOpen_2 = v1.IsMenuOpen
                        or v1.Carousel and v1.Carousel.IsOpen

                    if FFlagCapturesInExpReportMomentsCreationUI then
                        IsMenuOpen = IsMenuOpen or v2.MomentsCreationFlow.IsOpen
                        IsMenuOpen_2 = IsMenuOpen_2 or v1.MomentsCreationFlow.IsOpen
                    end

                    if IsMenuOpen_2 and not IsMenuOpen then
                        pcall(function() -- Line: 287; upvalues: SafetyService (upval)
                            SafetyService:ReportCapturesUIOpen()
                        end)
                        return
                    end

                    if not IsMenuOpen_2 and IsMenuOpen then
                        pcall(function() -- Line: 291; upvalues: SafetyService (upval)
                            SafetyService:ReportCapturesUIClose()
                        end)
                    end
                end)
            end)
        end

        onViewportSizeChanged(function(a1)
            -- Line: 299
            -- upvalues: u1 (val), ScreenSizeChanged (upval)
            -- types: a1: userdata
            u1._store:dispatch((ScreenSizeChanged(a1)))
        end)

        function u1.onToggleActivationFromChrome(...)
            -- Line: 303
            -- upvalues: u1 (val), onToggleActivation (upval), u46 (val), EventNames (upval)
            onToggleActivation(
                u1.getIsActive(),
                nil,
                u46,
                function(...) -- Line: 304; upvalues: u1 (upval)
                    u1._store:dispatch(...)
                end,
                EventNames.CapturesActivatedChrome,
                EventNames.CapturesDeactivatedChrome
            )
        end

        local u198 = makeWrapWithProviders(u1._store, u15)
        local v2 = CapturesPolicy.PolicyImplementation.read()
        local u209 = if not v2 then
            false
        else
            CapturesPolicy.Mapper(v2).eligibleForCapturesFeature()
        local u217 = if not v2 then
            false
        else
            CapturesPolicy.Mapper(v2).enableCapturesBulkManagement()
        local u218 = {fireAnalyticsEvent = u46}

        local function unmountMomentsCreationFlow()
            -- Line: 332
            -- upvalues: u1 (val), Roact (upval), FFlagCapturesInExpUseMomentsCreation (upval), Constants (upval)
            -- upvalues: Parent (upval), MomentsCreationFlowClosed (upval)
            local _momentsCreationFlowDestroyingConnection = u1._momentsCreationFlowDestroyingConnection
            u1._momentsCreationFlowDestroyingConnection = nil

            if _momentsCreationFlowDestroyingConnection then
                _momentsCreationFlowDestroyingConnection:Disconnect()
            end

            local _momentsCreationFlowHandle = u1._momentsCreationFlowHandle
            u1._momentsCreationFlowHandle = nil

            if _momentsCreationFlowHandle then
                Roact.unmount(_momentsCreationFlowHandle)
            end

            if FFlagCapturesInExpUseMomentsCreation
                and (u1._store:getState())[Constants.RoduxKey].MomentsCreationFlow.IsOpen then
                local MomentsCreation = require(Parent.MomentsCreation)
                MomentsCreation.resetCreationFlow(MomentsCreation.Enums.CreationFlowState.Preview)
                u1._store:dispatch((MomentsCreationFlowClosed()))
            end
        end

        function u1.mountCaptureManager(a1)
            -- Line: 357
            -- upvalues: u217 (val), u209 (val), u1 (val), u198 (val), u218 (val), React (upval)
            -- upvalues: CaptureManagerScreen (upval)
            -- types: a1: userdata
            if not u217 or not u209 then
                return
            end

            u1._captureManagerHandle = u198(
                a1,
                u218,
                {CaptureManager = React.createElement(CaptureManagerScreen)}
            )
        end

        function u1.mountCaptureOverlay(a1)
            -- Line: 369
            -- upvalues: u209 (val), React (upval), CaptureOverlay (upval), u1 (val), u198 (val), u218 (val)
            -- types: a1: userdata
            if not u209 then
                return
            end

            u1._captureOverlayHandle = u198(
                a1,
                u218,
                {CaptureOverlay = React.createElement(CaptureOverlay)}
            )
        end

        function u1.mountCarousel(a1)
            -- Line: 381
            -- upvalues: u209 (val), React (upval), CarouselScreen (upval), u1 (val), u198 (val), u218 (val)
            -- types: a1: userdata
            if not u209 then
                return
            end

            u1._carouselHandle = u198(
                a1,
                u218,
                {CarouselScreen = React.createElement(CarouselScreen)}
            )
        end

        function u1.mountCoreUI(a1, a2, a3)
            -- Line: 393
            -- upvalues: u209 (val), u46 (val), FFlagCapturesControlsGalleryButton (upval), u1 (val), u198 (val)
            -- upvalues: React (upval), CaptureServicePrompts (upval), CapturesCoreUI (upval)
            -- types: a1: userdata, a2: boolean?, a3: function?
            if not u209 then
                return
            end

            local v1 = {
                CaptureServicePrompts = React.createElement(CaptureServicePrompts),
                CapturesCoreUI = React.createElement(CapturesCoreUI),
            }
            u1._coreUiHandle = u198(
                a1,
                {
                    chromeEnabled = a2,
                    fireAnalyticsEvent = u46,
                    openGallery = if not FFlagCapturesControlsGalleryButton then nil else a3,
                },
                v1,
                "CapturesCoreUI"
            )
        end

        function u1.mountMenuPage(a1, a2, a3)
            -- Line: 410
            -- upvalues: u209 (val), u46 (val), u1 (val), u198 (val), React (upval), CapturesPage (upval)
            -- types: a1: userdata, a2: function, a3: boolean?
            if not u209 then
                return
            end

            u1._menuPageHandle = u198(
                a1,
                {chromeEnabled = a3, fireAnalyticsEvent = u46},
                {
                    CapturesPage = React.createElement(
                        CapturesPage,
                        {closeSettingsMenu = a2}
                    ),
                }
            )
        end

        function u1.mountMomentsCreationFlow(a1)
            -- Line: 425
            -- upvalues: FFlagCreateMomentsToast (upval), u209 (val), FFlagCapturesInExpUseMomentsCreation (upval)
            -- upvalues: u1 (val), unmountMomentsCreationFlow (val), u198 (val), u218 (val), React (upval)
            -- upvalues: MomentsCreationFlowScreen (upval)
            -- types: a1: userdata
            if not FFlagCreateMomentsToast or not u209 then
                return
            end

            if FFlagCapturesInExpUseMomentsCreation and u1._momentsCreationFlowHandle then
                unmountMomentsCreationFlow()
            end

            u1._momentsCreationFlowHandle = u198(
                a1,
                u218,
                {MomentsCreationFlowScreen = React.createElement(MomentsCreationFlowScreen)},
                nil,
                {withFoundationProvider = not FFlagCapturesInExpUseMomentsCreation}
            )

            if FFlagCapturesInExpUseMomentsCreation then
                u1._momentsCreationFlowDestroyingConnection = a1.Destroying:Connect(unmountMomentsCreationFlow)
            end
        end

        return u1
    end,
}