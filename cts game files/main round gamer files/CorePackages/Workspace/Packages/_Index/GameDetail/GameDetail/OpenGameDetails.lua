-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.OpenGameDetails
-- Decompile time: 18.23 ms

local GameDetail = script:FindFirstAncestor("GameDetail")
local SetGameDetailsPeekViewState = require(GameDetail.PeekView.SetGameDetailsPeekViewState)
local UseGameDetailsPeekView = require(GameDetail.PeekView.UseGameDetailsPeekView)
local Parent = GameDetail.Parent
local Cryo = require(Parent.Cryo)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FormFactor = require(Parent.FormFactor).Enums.FormFactor
local PeekViewState = require(Parent.PeekView).PeekViewState
local NavigationRodux = require(Parent.NavigationRodux)
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local Selectors = NavigationRodux.Selectors
local SharedFlags = require(Parent.SharedFlags)
local FFlagSignalsNavP2NavigationPrimitives = SharedFlags.FFlagSignalsNavP2NavigationPrimitives
local FFlagSignalsNavP3fGameDetails = SharedFlags.FFlagSignalsNavP3fGameDetails
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local FFlagSignalsNavPendingLock = SharedFlags.FFlagSignalsNavPendingLock
local FFlagUseNavigationSelectors = SharedFlags.FFlagUseNavigationSelectors
local FFlagFixSduiEdpTtiPeekCategory = SharedFlags.FFlagFixSduiEdpTtiPeekCategory
local FFlagFixSduiEdpTtiColdStart = SharedFlags.FFlagFixSduiEdpTtiColdStart
local FFlagEDPTTIParityDefinitions = SharedFlags.FFlagEDPTTIParityDefinitions
local RobloxAppNavigation = require(Parent.RobloxAppNavigation)
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    RobloxAppNavigation.NavigationCommands
local AppNavigationRegistry = if not FFlagSignalsNavP3fGameDetails then
    nil
else
    RobloxAppNavigation.AppNavigationRegistry
local SduiSurfaceLoadTimeTracker = (require(Parent.SduiSharedUtilities)).SduiSurfaceLoadTimeTracker
local DeviceType = require(Parent.RobloxAppEnums).DeviceType
local FetchGamePlayButtonData = require(Parent.GamePlayButton).FetchGamePlayButtonData
local Display = require(Parent.Display)
local Responsive = require(Parent.Responsive)
local fetchExperienceDetailsPage = require(script.Parent.ExperienceDetailsPage.fetchExperienceDetailsPage)
local getExperienceDetailsPageKey = require(script.Parent.ExperienceDetailsPage.getExperienceDetailsPageKey)
local createExperienceDetailsPageTimer = require(script.Parent.ExperienceDetailsPage.createExperienceDetailsPageTimer)
local GameDetailTelemetry = require(Parent.GameDetailTelemetry)
local EDPTTIManager = GameDetailTelemetry.EDPTTIManager
local FFlagEDPTTITrackingEnabled = GameDetailTelemetry.FFlagEDPTTITrackingEnabled
local EDPTTIConstants = GameDetailTelemetry.EDPTTIConstants

return function(a1, a2, a3, a4)
    -- Line: 49
    -- upvalues: FFlagSignalsNavP3fGameDetails (val), FFlagSignalsNavPendingLock (val), AppNavigationRegistry (val)
    -- upvalues: FFlagUseNavigationSelectors (val), Selectors (val), FFlagEDPTTITrackingEnabled (val)
    -- upvalues: FFlagFixSduiEdpTtiColdStart (val), FFlagEDPTTIParityDefinitions (val), EDPTTIManager (val)
    -- upvalues: EDPTTIConstants (val), FFlagFixSduiEdpTtiPeekCategory (val), Display (val), Responsive (val)
    -- upvalues: DeviceType (val), createExperienceDetailsPageTimer (val), getExperienceDetailsPageKey (val)
    -- upvalues: SduiSurfaceLoadTimeTracker (val), Cryo (val), FetchGamePlayButtonData (val)
    -- upvalues: fetchExperienceDetailsPage (val), FormFactor (val), UseGameDetailsPeekView (val), AppPage (val)
    -- upvalues: PeekViewState (val), SetGameDetailsPeekViewState (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), FFlagSignalsNavP2NavigationPrimitives (val), NavigateDown (val)
    -- types: a3: table?
    return function(a1_2)
        -- Line: 50
        -- upvalues: FFlagSignalsNavP3fGameDetails (upval), FFlagSignalsNavPendingLock (upval)
        -- upvalues: AppNavigationRegistry (upval), FFlagUseNavigationSelectors (upval), Selectors (upval)
        -- upvalues: FFlagEDPTTITrackingEnabled (upval), FFlagFixSduiEdpTtiColdStart (upval)
        -- upvalues: FFlagEDPTTIParityDefinitions (upval), EDPTTIManager (upval), EDPTTIConstants (upval)
        -- upvalues: FFlagFixSduiEdpTtiPeekCategory (upval), Display (upval), Responsive (upval), DeviceType (upval)
        -- upvalues: createExperienceDetailsPageTimer (upval), getExperienceDetailsPageKey (upval), a1 (val)
        -- upvalues: SduiSurfaceLoadTimeTracker (upval), a3 (ref), Cryo (upval), a4 (val)
        -- upvalues: FetchGamePlayButtonData (upval), fetchExperienceDetailsPage (upval), FormFactor (upval)
        -- upvalues: UseGameDetailsPeekView (upval), AppPage (upval), PeekViewState (upval)
        -- upvalues: SetGameDetailsPeekViewState (upval), a2 (val), FFlagSignalsNavP3Dispatch (upval)
        -- upvalues: NavigationCommands (upval), FFlagSignalsNavP2NavigationPrimitives (upval), NavigateDown (upval)
        local SDUI_PEEK_VIEW, v1, v2
        local v3 = a1_2:getState()
        local FormFactor_2 = v3.FormFactor
        local viewState = v3.GameDetailsPeekView.viewState

        if FFlagSignalsNavP3fGameDetails then
            if FFlagSignalsNavPendingLock then
                if AppNavigationRegistry.isNavigationLocked(false) then
                    return
                end

                if FFlagEDPTTITrackingEnabled and not FFlagFixSduiEdpTtiColdStart then
                    if not FFlagEDPTTIParityDefinitions then
                        EDPTTIManager.startTracking(EDPTTIConstants.EDP_ENTRY_PATH.GAME_DETAIL_OPEN_GAME_DETAILS)
                    else
                        EDPTTIManager.restartTracking(EDPTTIConstants.EDP_ENTRY_PATH.GAME_DETAIL_OPEN_GAME_DETAILS)
                    end
                end

                if not FFlagFixSduiEdpTtiPeekCategory then
                    SDUI_PEEK_VIEW = if v3.DeviceType ~= DeviceType.Phone then
                        EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_FULL_PAGE
                    else
                        EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_PEEK_VIEW
                else
                    v1 = Display.GetDisplayStore(false).getViewportSize(false)
                    v2 = Responsive.GetInputModeStore(false).getPreferredInputType(false)
                    SDUI_PEEK_VIEW = if not Responsive.getIsCompactTouch(v1, v2) then
                        EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_FULL_PAGE
                    else
                        EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_PEEK_VIEW
                end

                v1 = if not FFlagEDPTTIParityDefinitions then
                    SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
                        getExperienceDetailsPageKey((tostring(a1))),
                        {
                            manualSurfaceReady = true,
                            eventName = EDPTTIConstants.EDP_TTI_EVENT_NAME,
                            metadata = {
                                page = EDPTTIConstants.EDP_ENTRY_PATH.GAME_DETAIL_OPEN_GAME_DETAILS,
                                category = SDUI_PEEK_VIEW,
                            },
                        }
                    )
                else
                    createExperienceDetailsPageTimer(
                        getExperienceDetailsPageKey((tostring(a1))),
                        {
                            page = EDPTTIConstants.EDP_ENTRY_PATH.GAME_DETAIL_OPEN_GAME_DETAILS,
                            category = SDUI_PEEK_VIEW,
                        }
                    )
                a3 = Cryo.Dictionary.join(
                    a3 or {},
                    {pageTimer = v1}
                )

                if a4 ~= nil then
                    a1_2:dispatch((FetchGamePlayButtonData.Fetch(a4, (tostring(a1)))))
                end

                fetchExperienceDetailsPage(tostring(a1), v1)

                if FormFactor_2 ~= FormFactor.COMPACT or not UseGameDetailsPeekView() then
                    v2 = {
                        name = AppPage.ExperienceDetail,
                        detail = tostring(a1),
                        extraProps = a3,
                    }
                else
                    v2 = {name = AppPage.GameDetail, detail = tostring(a1), extraProps = a3}

                    if viewState == PeekViewState.Full or viewState == PeekViewState.Extended then
                        v2 = Cryo.Dictionary.join(
                            v2,
                            {
                                extraProps = Cryo.Dictionary.join(
                                    v2.extraProps or {},
                                    {mountAsFullView = true}
                                ),
                            }
                        )
                    elseif not a3 or not a3.mountAsFullView then
                        a1_2:dispatch((SetGameDetailsPeekViewState(PeekViewState.Closed)))
                        a2.clearAppScreens({AppPage.GameDetail})
                    else
                        v2 = Cryo.Dictionary.join(
                            v2,
                            {
                                extraProps = Cryo.Dictionary.join(
                                    v2.extraProps or {},
                                    {mountAsFullView = true}
                                ),
                            }
                        )
                    end
                end

                if FFlagSignalsNavP3Dispatch then
                    NavigationCommands.down(NavigationCommands.fromLegacyPage(v2), FFlagSignalsNavP2NavigationPrimitives or nil)
                    return
                end

                a1_2:dispatch((NavigateDown(v2, FFlagSignalsNavP2NavigationPrimitives or nil)))

                return
            end

            if AppNavigationRegistry.get().getIsNavigating() then
                return
            end

            if FFlagEDPTTITrackingEnabled and not FFlagFixSduiEdpTtiColdStart then
                if not FFlagEDPTTIParityDefinitions then
                    EDPTTIManager.startTracking(EDPTTIConstants.EDP_ENTRY_PATH.GAME_DETAIL_OPEN_GAME_DETAILS)
                else
                    EDPTTIManager.restartTracking(EDPTTIConstants.EDP_ENTRY_PATH.GAME_DETAIL_OPEN_GAME_DETAILS)
                end
            end

            if not FFlagFixSduiEdpTtiPeekCategory then
                SDUI_PEEK_VIEW = if v3.DeviceType ~= DeviceType.Phone then
                    EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_FULL_PAGE
                else
                    EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_PEEK_VIEW
            else
                v1 = Display.GetDisplayStore(false).getViewportSize(false)
                v2 = Responsive.GetInputModeStore(false).getPreferredInputType(false)
                SDUI_PEEK_VIEW = if not Responsive.getIsCompactTouch(v1, v2) then
                    EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_FULL_PAGE
                else
                    EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_PEEK_VIEW
            end

            v1 = if not FFlagEDPTTIParityDefinitions then
                SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
                    getExperienceDetailsPageKey((tostring(a1))),
                    {
                        manualSurfaceReady = true,
                        eventName = EDPTTIConstants.EDP_TTI_EVENT_NAME,
                        metadata = {
                            page = EDPTTIConstants.EDP_ENTRY_PATH.GAME_DETAIL_OPEN_GAME_DETAILS,
                            category = SDUI_PEEK_VIEW,
                        },
                    }
                )
            else
                createExperienceDetailsPageTimer(
                    getExperienceDetailsPageKey((tostring(a1))),
                    {
                        page = EDPTTIConstants.EDP_ENTRY_PATH.GAME_DETAIL_OPEN_GAME_DETAILS,
                        category = SDUI_PEEK_VIEW,
                    }
                )
            a3 = Cryo.Dictionary.join(
                a3 or {},
                {pageTimer = v1}
            )

            if a4 ~= nil then
                a1_2:dispatch((FetchGamePlayButtonData.Fetch(a4, (tostring(a1)))))
            end

            fetchExperienceDetailsPage(tostring(a1), v1)

            if FormFactor_2 ~= FormFactor.COMPACT or not UseGameDetailsPeekView() then
                v2 = {name = AppPage.ExperienceDetail, detail = tostring(a1), extraProps = a3}
            else
                v2 = {name = AppPage.GameDetail, detail = tostring(a1), extraProps = a3}

                if viewState == PeekViewState.Full or viewState == PeekViewState.Extended then
                    v2 = Cryo.Dictionary.join(
                        v2,
                        {
                            extraProps = Cryo.Dictionary.join(
                                v2.extraProps or {},
                                {mountAsFullView = true}
                            ),
                        }
                    )
                elseif not a3 or not a3.mountAsFullView then
                    a1_2:dispatch((SetGameDetailsPeekViewState(PeekViewState.Closed)))
                    a2.clearAppScreens({AppPage.GameDetail})
                else
                    v2 = Cryo.Dictionary.join(
                        v2,
                        {
                            extraProps = Cryo.Dictionary.join(
                                v2.extraProps or {},
                                {mountAsFullView = true}
                            ),
                        }
                    )
                end
            end

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v2), FFlagSignalsNavP2NavigationPrimitives or nil)
                return
            end

            a1_2:dispatch((NavigateDown(v2, FFlagSignalsNavP2NavigationPrimitives or nil)))

            return
        end

        if FFlagUseNavigationSelectors then
            if Selectors.selectNavigationLocked(v3) then
                return
            end

            if FFlagEDPTTITrackingEnabled and not FFlagFixSduiEdpTtiColdStart then
                if not FFlagEDPTTIParityDefinitions then
                    EDPTTIManager.startTracking(EDPTTIConstants.EDP_ENTRY_PATH.GAME_DETAIL_OPEN_GAME_DETAILS)
                else
                    EDPTTIManager.restartTracking(EDPTTIConstants.EDP_ENTRY_PATH.GAME_DETAIL_OPEN_GAME_DETAILS)
                end
            end

            if not FFlagFixSduiEdpTtiPeekCategory then
                SDUI_PEEK_VIEW = if v3.DeviceType ~= DeviceType.Phone then
                    EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_FULL_PAGE
                else
                    EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_PEEK_VIEW
            else
                v1 = Display.GetDisplayStore(false).getViewportSize(false)
                v2 = Responsive.GetInputModeStore(false).getPreferredInputType(false)
                SDUI_PEEK_VIEW = if not Responsive.getIsCompactTouch(v1, v2) then
                    EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_FULL_PAGE
                else
                    EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_PEEK_VIEW
            end

            v1 = if not FFlagEDPTTIParityDefinitions then
                SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
                    getExperienceDetailsPageKey((tostring(a1))),
                    {
                        manualSurfaceReady = true,
                        eventName = EDPTTIConstants.EDP_TTI_EVENT_NAME,
                        metadata = {
                            page = EDPTTIConstants.EDP_ENTRY_PATH.GAME_DETAIL_OPEN_GAME_DETAILS,
                            category = SDUI_PEEK_VIEW,
                        },
                    }
                )
            else
                createExperienceDetailsPageTimer(
                    getExperienceDetailsPageKey((tostring(a1))),
                    {
                        page = EDPTTIConstants.EDP_ENTRY_PATH.GAME_DETAIL_OPEN_GAME_DETAILS,
                        category = SDUI_PEEK_VIEW,
                    }
                )
            a3 = Cryo.Dictionary.join(
                a3 or {},
                {pageTimer = v1}
            )

            if a4 ~= nil then
                a1_2:dispatch((FetchGamePlayButtonData.Fetch(a4, (tostring(a1)))))
            end

            fetchExperienceDetailsPage(tostring(a1), v1)

            if FormFactor_2 ~= FormFactor.COMPACT or not UseGameDetailsPeekView() then
                v2 = {name = AppPage.ExperienceDetail, detail = tostring(a1), extraProps = a3}
            else
                v2 = {name = AppPage.GameDetail, detail = tostring(a1), extraProps = a3}

                if viewState == PeekViewState.Full or viewState == PeekViewState.Extended then
                    v2 = Cryo.Dictionary.join(
                        v2,
                        {
                            extraProps = Cryo.Dictionary.join(
                                v2.extraProps or {},
                                {mountAsFullView = true}
                            ),
                        }
                    )
                elseif not a3 or not a3.mountAsFullView then
                    a1_2:dispatch((SetGameDetailsPeekViewState(PeekViewState.Closed)))
                    a2.clearAppScreens({AppPage.GameDetail})
                else
                    v2 = Cryo.Dictionary.join(
                        v2,
                        {
                            extraProps = Cryo.Dictionary.join(
                                v2.extraProps or {},
                                {mountAsFullView = true}
                            ),
                        }
                    )
                end
            end

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v2), FFlagSignalsNavP2NavigationPrimitives or nil)
                return
            end

            a1_2:dispatch((NavigateDown(v2, FFlagSignalsNavP2NavigationPrimitives or nil)))

            return
        end

        if v3.Navigation.lockNavigationActions then
            return
        end

        if FFlagEDPTTITrackingEnabled and not FFlagFixSduiEdpTtiColdStart then
            if not FFlagEDPTTIParityDefinitions then
                EDPTTIManager.startTracking(EDPTTIConstants.EDP_ENTRY_PATH.GAME_DETAIL_OPEN_GAME_DETAILS)
            else
                EDPTTIManager.restartTracking(EDPTTIConstants.EDP_ENTRY_PATH.GAME_DETAIL_OPEN_GAME_DETAILS)
            end
        end

        if not FFlagFixSduiEdpTtiPeekCategory then
            SDUI_PEEK_VIEW = if v3.DeviceType ~= DeviceType.Phone then
                EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_FULL_PAGE
            else
                EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_PEEK_VIEW
        else
            v1 = Display.GetDisplayStore(false).getViewportSize(false)
            v2 = Responsive.GetInputModeStore(false).getPreferredInputType(false)
            SDUI_PEEK_VIEW = if not Responsive.getIsCompactTouch(v1, v2) then
                EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_FULL_PAGE
            else
                EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_PEEK_VIEW
        end

        v1 = if not FFlagEDPTTIParityDefinitions then
            SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
                getExperienceDetailsPageKey((tostring(a1))),
                {
                    manualSurfaceReady = true,
                    eventName = EDPTTIConstants.EDP_TTI_EVENT_NAME,
                    metadata = {
                        page = EDPTTIConstants.EDP_ENTRY_PATH.GAME_DETAIL_OPEN_GAME_DETAILS,
                        category = SDUI_PEEK_VIEW,
                    },
                }
            )
        else
            createExperienceDetailsPageTimer(
                getExperienceDetailsPageKey((tostring(a1))),
                {
                    page = EDPTTIConstants.EDP_ENTRY_PATH.GAME_DETAIL_OPEN_GAME_DETAILS,
                    category = SDUI_PEEK_VIEW,
                }
            )
        a3 = Cryo.Dictionary.join(
            a3 or {},
            {pageTimer = v1}
        )

        if a4 ~= nil then
            a1_2:dispatch((FetchGamePlayButtonData.Fetch(a4, (tostring(a1)))))
        end

        fetchExperienceDetailsPage(tostring(a1), v1)

        if FormFactor_2 ~= FormFactor.COMPACT or not UseGameDetailsPeekView() then
            v2 = {name = AppPage.ExperienceDetail, detail = tostring(a1), extraProps = a3}
        else
            v2 = {name = AppPage.GameDetail, detail = tostring(a1), extraProps = a3}

            if viewState == PeekViewState.Full or viewState == PeekViewState.Extended then
                v2 = Cryo.Dictionary.join(
                    v2,
                    {
                        extraProps = Cryo.Dictionary.join(
                            v2.extraProps or {},
                            {mountAsFullView = true}
                        ),
                    }
                )
            elseif not a3 or not a3.mountAsFullView then
                a1_2:dispatch((SetGameDetailsPeekViewState(PeekViewState.Closed)))
                a2.clearAppScreens({AppPage.GameDetail})
            else
                v2 = Cryo.Dictionary.join(
                    v2,
                    {
                        extraProps = Cryo.Dictionary.join(
                            v2.extraProps or {},
                            {mountAsFullView = true}
                        ),
                    }
                )
            end
        end

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v2), FFlagSignalsNavP2NavigationPrimitives or nil)
            return
        end

        a1_2:dispatch((NavigateDown(v2, FFlagSignalsNavP2NavigationPrimitives or nil)))
    end
end