-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.InspectAndBuy
-- Decompile time: 20.61 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local MouseIconOverrideService = require(CorePackages.Workspace.Packages.CoreScriptsCommon).MouseIconOverrideService
local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Symbol = require(CorePackages.Workspace.Packages.AppCommonLib).Symbol
local renderWithCoreScriptsStyleProvider = require(CoreGui.RobloxGui.Modules.Common.renderWithCoreScriptsStyleProvider)
local SelectionCursorProvider = require(CorePackages.Packages.UIBlox).App.SelectionImage.SelectionCursorProvider
local IxpUtils = require(CorePackages.Workspace.Packages.IxpUtils)
local u87 = game:DefineFastString("AXInspectAndBuyLayerName", "Experience.Menu")
local u93 = game:DefineFastFlag("AXEnableInspectAndBuyExposureLogging", false)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local FocusNavigationUtils = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusRoot = FocusNavigationUtils.FocusRoot
local CoreScriptsRootProvider = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).CoreScriptsRootProvider
local Chrome = RobloxGui.Modules.Chrome
local Enabled = require(CorePackages.Workspace.Packages.Chrome).Enabled
local Service = if not Enabled() then nil else require(Chrome.Service)
local FFlagEnableConsoleExpControls = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableConsoleExpControls
local Parent = script.Parent.Parent
local SetDetailsInformation = require(Parent.Actions.SetDetailsInformation)
local SetTryingOnInfo = require(Parent.Actions.SetTryingOnInfo)
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local Analytics = require(Parent.Services.Analytics)
local InspectAndBuyReducer = require(Parent.Reducers.InspectAndBuyReducer)
local Container = require(Parent.Components.Container)
local InspectAndBuyBaseContainer = require(Parent.Components.InspectAndBuyBaseContainer)
local Constants = require(Parent.Constants)
local CompactView = require(Parent.CompactView)
local WideView = require(Parent.WideView)
local WideLandscapeView = require(Parent.WideLandscapeView)
local SetGamepadEnabled = require(Parent.Actions.SetGamepadEnabled)
local SetView = require(Parent.Actions.SetView)
local SetPlayerId = require(Parent.Actions.SetPlayerId)
local SetPlayerName = require(Parent.Actions.SetPlayerName)
local SetLocale = require(Parent.Actions.SetLocale)
local SetItemBeingPurchased = require(Parent.Actions.SetItemBeingPurchased)
local SetIsSubjectToChinaPolicies = require(Parent.Actions.SetIsSubjectToChinaPolicies)
local UpdateStoreId = require(Parent.Actions.UpdateStoreId)
local GetAssetsFromHumanoidDescriptionV2 = if not require(Parent.Flags.FFlagAXEnableFetchAvatarPreview) then
    require(Parent.Thunks.GetAssetsFromHumanoidDescription)
else
    require(Parent.Thunks.GetAssetsFromHumanoidDescriptionV2)
local UpdateOwnedStatus = require(Parent.Thunks.UpdateOwnedStatus)
local ReportPurchaseSuccessUnifiedEvent = require(Parent.Thunks.ReportPurchaseSuccessUnifiedEvent)
local FFlagAXIaBSinglePurchaseUnifiedEvents = require(Parent.Flags.FFlagAXIaBSinglePurchaseUnifiedEvents)
local GetCharacterModelFromUserId = require(Parent.Thunks.GetCharacterModelFromUserId)
local GetPlayerName = require(Parent.Thunks.GetPlayerName)
local InspectAndBuyContext = require(Parent.Components.InspectAndBuyContext)
local CloseOverlay = require(Parent.Actions.CloseOverlay)
local AvatarExperienceInspectAndBuy = require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)
local getViewType = AvatarExperienceInspectAndBuy.Utils.getViewType
local InspectAndBuyVersion = AvatarExperienceInspectAndBuy.Enums.InspectAndBuyVersion
local AvatarExperienceFlags = require(CorePackages.Workspace.Packages.AvatarExperienceFlags)
local FFlagEnableInspectAndBuyV2RootFlag = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableInspectAndBuyV2RootFlag
local FFlagAXEnableInspectAndBuyFocusNavigation = AvatarExperienceFlags.FFlagAXEnableInspectAndBuyFocusNavigation
local FFlagAXInspectAndBuyAvatarBackground = AvatarExperienceFlags.FFlagAXInspectAndBuyAvatarBackground
local CachedPolicyService = require(CorePackages.Workspace.Packages.CachedPolicyService)
local FFlagAXEnableNewInspectAndBuyContainer = require(Parent.Flags.FFlagAXEnableNewInspectAndBuyContainer)
local OverrideCursorInspectMenu = Symbol.named("OverrideCursorInspectMenu")
local v1 = Roact.PureComponent:extend("InspectAndBuy")

function v1.pushMouseIconOverride(a1)
    -- Line: 88
    -- upvalues: UserInputService (val), MouseIconOverrideService (val), OverrideCursorInspectMenu (val)
    if UserInputService:GetLastInputType().Name:find("Gamepad") then
        MouseIconOverrideService.push(OverrideCursorInspectMenu, Enum.OverrideMouseIconBehavior.ForceHide)
        return
    end

    MouseIconOverrideService.push(OverrideCursorInspectMenu, Enum.OverrideMouseIconBehavior.ForceShow)
end

function v1.popMouseIconOverride(a1)
    -- Line: 99
    -- upvalues: MouseIconOverrideService (val), OverrideCursorInspectMenu (val)
    MouseIconOverrideService.pop(OverrideCursorInspectMenu)
end

function v1:configureInputType(a2) -- Line: 103; upvalues: UserInputService (val), SetGamepadEnabled (val)
    if (a2 or UserInputService:GetLastInputType()).Name:find("Gamepad") then
        self.state.store:dispatch((SetGamepadEnabled(true)))
        return
    end

    self.state.store:dispatch((SetGamepadEnabled(false)))
end

function v1:updateView()
    -- Line: 114
    -- upvalues: FFlagAXEnableNewInspectAndBuyContainer (val), SetView (val), getViewType (val), Constants (val)
    local ViewportSize = workspace.CurrentCamera.ViewportSize

    if FFlagAXEnableNewInspectAndBuyContainer then
        self.state.store:dispatch((SetView((getViewType(ViewportSize)))))
        return
    end

    local Wide = Constants.View.Wide

    if ViewportSize.X < 600 then
        Wide = Constants.View.Compact
    elseif ViewportSize.Y < ViewportSize.X and ViewportSize.X < 800 then
        Wide = Constants.View.WideLandscape
    end

    self.state.store:dispatch((SetView(Wide)))
end

function v1.init(a1)
    -- Line: 132
    -- upvalues: Network (val), Analytics (val), FFlagEnableInspectAndBuyV2RootFlag (val), InspectAndBuyVersion (val)
    -- upvalues: Rodux (val), InspectAndBuyReducer (val), Thunk (val), Constants (val), CompactView (val)
    -- upvalues: WideView (val), WideLandscapeView (val), UpdateStoreId (val), SetPlayerName (val), SetLocale (val)
    -- upvalues: LocalizationService (val), SetPlayerId (val), GetAssetsFromHumanoidDescriptionV2 (val)
    -- upvalues: FFlagAXIaBSinglePurchaseUnifiedEvents (val), ReportPurchaseSuccessUnifiedEvent (val)
    -- upvalues: UpdateOwnedStatus (val), SetItemBeingPurchased (val)
    local playerId = a1.props.playerId
    local playerName = a1.props.playerName
    local ctx = a1.props.ctx
    a1.connections = {}
    local network = a1.props.network or Network.new()
    a1.network = network
    a1.analytics = Analytics.new(playerId, ctx, if not FFlagEnableInspectAndBuyV2RootFlag then InspectAndBuyVersion.Version1 else InspectAndBuyVersion.Version2)
    a1.humanoidDescription = a1.props.humanoidDescription

    a1.analytics.reportOpenInspectMenu()

    local v1 = {}
    local new_2 = Rodux.Store.new
    local v2 = {}
    local middleware = Thunk.middleware
    local v3 = {}
    v3[Network] = a1.network
    v3[Analytics] = a1.analytics
    v2[1] = middleware(v3)
    v1.store = new_2(
        InspectAndBuyReducer,
        {},
        v2
    )
    v1.views = {
        [Constants.View.Compact] = CompactView,
        [Constants.View.Wide] = WideView,
        [Constants.View.WideLandscape] = WideLandscapeView,
    }
    a1.state = v1

    a1.state.store:dispatch((UpdateStoreId()))
    a1.state.store:dispatch((SetPlayerName(playerName)))
    a1.state.store:dispatch((SetLocale(LocalizationService.RobloxLocaleId)))

    if playerId then
        a1.state.store:dispatch((SetPlayerId(playerId)))
    end

    if a1.humanoidDescription then
        a1.state.store:dispatch((GetAssetsFromHumanoidDescriptionV2(a1.humanoidDescription, false)))
    end

    function a1.onPromptPurchaseFinished(a1_2, a2, a3)
        -- Line: 183
        -- upvalues: a1 (val), Constants (upval), FFlagAXIaBSinglePurchaseUnifiedEvents (upval)
        -- upvalues: ReportPurchaseSuccessUnifiedEvent (upval), UpdateOwnedStatus (upval), SetItemBeingPurchased (upval)
        local itemBeingPurchased = a1.state.store:getState().itemBeingPurchased
        a1.analytics.sendCounter(Constants.Counters.PurchaseFinished)

        if a3 and (tostring(a2)) == itemBeingPurchased.itemId then
            if not FFlagAXIaBSinglePurchaseUnifiedEvents then
                a1.analytics.reportPurchaseSuccess(itemBeingPurchased.itemType, itemBeingPurchased.itemId)
            else
                a1.state.store:dispatch((ReportPurchaseSuccessUnifiedEvent(itemBeingPurchased.itemId, itemBeingPurchased.itemType, itemBeingPurchased.resalePrice)))
            end

            a1.state.store:dispatch((UpdateOwnedStatus(itemBeingPurchased.itemId, itemBeingPurchased.itemType)))

            if itemBeingPurchased.itemType == Constants.ItemType.Asset then
                a1.analytics.sendCounter(Constants.Counters.PurchaseSucceededAsset)
            elseif itemBeingPurchased.itemType ~= Constants.ItemType.Bundle then
                a1.analytics.sendCounter(Constants.Counters.PurchaseSucceededOther)
            else
                a1.analytics.sendCounter(Constants.Counters.PurchaseSucceededBundle)
            end
        end

        a1.state.store:dispatch((SetItemBeingPurchased(nil, nil)))
    end
end

function v1.didMount(a1)
    -- Line: 213
    -- upvalues: u93 (val), IxpUtils (val), u87 (val), FFlagEnableConsoleExpControls (val), Enabled (val), Service (val)
    -- upvalues: UserInputService (val), LocalizationService (val), SetLocale (val), GuiService (val)
    -- upvalues: CachedPolicyService (val), SetIsSubjectToChinaPolicies (val), MarketplaceService (val), Players (val)
    -- upvalues: GetCharacterModelFromUserId (val), GetAssetsFromHumanoidDescriptionV2 (val)
    -- upvalues: FFlagAXInspectAndBuyAvatarBackground (val), GetPlayerName (val)
    local playerId = a1.props.playerId
    a1.isMounted = true

    a1:updateView()
    a1:bindButtonB()
    a1:configureInputType()
    a1:pushMouseIconOverride()

    if u93 then
        IxpUtils.logLayerExposure(u87)
    end

    if FFlagEnableConsoleExpControls and Enabled() then
        Service:setHideShortcutBar("InspectAndBuy", true)
    end

    local v1 = UserInputService.LastInputTypeChanged:Connect(function(a1_2) -- Line: 230; upvalues: a1 (val)
        a1:configureInputType(a1_2)
    end)
    local v2 = (workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(function()
        -- Line: 236
        -- upvalues: a1 (val)
        a1:updateView()
    end)
    local v3 = (LocalizationService:GetPropertyChangedSignal("RobloxLocaleId")):Connect(function()
        -- Line: 240
        -- upvalues: a1 (val), SetLocale (upval), LocalizationService (upval)
        a1.state.store:dispatch((SetLocale(LocalizationService.RobloxLocaleId)))
    end)
    local v4 = GuiService.MenuOpened:Connect(function() -- Line: 244; upvalues: a1 (val), GuiService (upval)
        a1:popMouseIconOverride()

        GuiService.SelectedCoreObject = nil
    end)
    local v5 = GuiService.MenuClosed:Connect(function() -- Line: 249; upvalues: a1 (val)
        a1:pushMouseIconOverride()
    end)

    coroutine.wrap(function()
        -- Line: 253
        -- upvalues: CachedPolicyService (upval), a1 (val), SetIsSubjectToChinaPolicies (upval)
        local v1 = CachedPolicyService:IsSubjectToChinaPolicies()
        a1.state.store:dispatch((SetIsSubjectToChinaPolicies(v1)))
    end)()

    local v6 = MarketplaceService.PromptPurchaseFinished:Connect(a1.onPromptPurchaseFinished)
    local v7 = MarketplaceService.PromptBundlePurchaseFinished:Connect(a1.onPromptPurchaseFinished)
    local v8 = a1.state.store.changed:connect(function(a1_2, a2) -- Line: 266; upvalues: a1 (val)
        a1:update(a1_2, a2)
    end)

    table.insert(a1.connections, v2)
    table.insert(a1.connections, v3)
    table.insert(a1.connections, v4)
    table.insert(a1.connections, v5)
    table.insert(a1.connections, v1)
    table.insert(a1.connections, v6)
    table.insert(a1.connections, v7)
    table.insert(a1.connections, v8)

    a1.state.store:dispatch(
        (GetCharacterModelFromUserId(
            Players.LocalPlayer.UserId,
            true,
            function(a1_2) -- Line: 280; upvalues: a1 (val), GetAssetsFromHumanoidDescriptionV2 (upval)
                if a1 and a1.isMounted then
                    a1.localPlayerModel = a1_2
                    local HumanoidDescription = a1_2.Humanoid.HumanoidDescription

                    if HumanoidDescription then
                        a1.state.store:dispatch((GetAssetsFromHumanoidDescriptionV2(HumanoidDescription, true)))
                    end

                    a1:setState({obtainedLocalPlayerModel = true})
                end
            end
        ))
    )

    if playerId then
        a1.state.store:dispatch(
            (GetCharacterModelFromUserId(
                playerId,
                false,
                function(a1_2)
                    -- Line: 296
                    -- upvalues: a1 (val), FFlagAXInspectAndBuyAvatarBackground (upval)
                    -- upvalues: GetAssetsFromHumanoidDescriptionV2 (upval)
                    if a1 and a1.isMounted then
                        a1.playerModel = a1_2
                        local HumanoidDescription = a1.playerModel.Humanoid.HumanoidDescription

                        if HumanoidDescription then
                            a1.state.store:dispatch(
                                (GetAssetsFromHumanoidDescriptionV2(
                                    HumanoidDescription,
                                    false,
                                    if not FFlagAXInspectAndBuyAvatarBackground then
                                        nil
                                    else
                                        function() -- Line: 303; upvalues: a1 (upval)
                                            return a1.isMounted
                                        end
                                ))
                            )
                        end

                        a1:setState({obtainedPlayerModel = true})
                    end
                end
            ))
        )

        a1.state.store:dispatch((GetPlayerName(playerId)))
    end
end

function v1:update(a2, a3) -- Line: 322; upvalues: ContextActionService (val)
    if not a2.visible and a3.visible then
        ContextActionService:UnbindCoreAction("BackButtonInspectMenu")
        return
    end

    if a2.visible and not a3.visible then
        self:bindButtonB()
    end
end

function v1.willUnmount(a1)
    -- Line: 330
    -- upvalues: ContextActionService (val), FFlagEnableConsoleExpControls (val), Enabled (val), Service (val)
    a1.isMounted = false

    for k, v in pairs(a1.connections) do
        v:disconnect()
    end

    ContextActionService:UnbindCoreAction("BackButtonInspectMenu")
    a1:popMouseIconOverride()

    if FFlagEnableConsoleExpControls and Enabled() then
        Service:setHideShortcutBar("InspectAndBuy", false)
    end
end

function v1.render(a1)
    -- Line: 344
    -- upvalues: FFlagAXEnableNewInspectAndBuyContainer (val), Roact (val), CoreScriptsRootProvider (val)
    -- upvalues: FFlagAXEnableInspectAndBuyFocusNavigation (val), RoactRodux (val), InspectAndBuyBaseContainer (val)
    -- upvalues: FFlagAXInspectAndBuyAvatarBackground (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: InspectAndBuyContext (val), renderWithCoreScriptsStyleProvider (val), SelectionCursorProvider (val)
    -- upvalues: Container (val)
    local localPlayerModel = a1.localPlayerModel

    if not FFlagAXEnableNewInspectAndBuyContainer then
        return Roact.createElement(
            InspectAndBuyContext.Provider,
            {value = a1.state.views},
            {
                StoreProvider = Roact.createElement(
                    RoactRodux.StoreProvider,
                    {store = a1.state.store},
                    {
                        ThemeProvider = renderWithCoreScriptsStyleProvider({
                            CursorProvider = Roact.createElement(
                                SelectionCursorProvider,
                                {},
                                {
                                    Container = Roact.createElement(
                                        Container,
                                        {localPlayerModel = localPlayerModel}
                                    ),
                                }
                            ),
                        }),
                    }
                ),
            }
        )
    end

    return Roact.createElement(
        "Folder",
        {Name = "InspectAndBuyApp"},
        {
            CoreScriptsRootProvider = Roact.createElement(
                CoreScriptsRootProvider,
                {},
                if not FFlagAXEnableInspectAndBuyFocusNavigation then
                    {
                        FocusNavigationWrapper = Roact.createElement(
                            FocusRoot,
                            {
                                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                            },
                            {
                                StoreProvider = Roact.createElement(
                                    RoactRodux.StoreProvider,
                                    {store = a1.state.store},
                                    {
                                        Container = Roact.createElement(
                                            InspectAndBuyBaseContainer,
                                            {
                                                localPlayerModel = localPlayerModel,
                                                analytics = a1.analytics,
                                                playerId = if not FFlagAXInspectAndBuyAvatarBackground then
                                                    nil
                                                else
                                                    a1.props.playerId,
                                            }
                                        ),
                                    }
                                ),
                            }
                        ),
                    }
                else
                    {
                        StoreProvider = Roact.createElement(
                            RoactRodux.StoreProvider,
                            {store = a1.state.store},
                            {
                                Container = Roact.createElement(
                                    InspectAndBuyBaseContainer,
                                    {
                                        localPlayerModel = localPlayerModel,
                                        analytics = a1.analytics,
                                        playerId = if not FFlagAXInspectAndBuyAvatarBackground then
                                            nil
                                        else
                                            a1.props.playerId,
                                    }
                                ),
                            }
                        ),
                    }
            ),
        }
    )
end

function v1.bindButtonB(a1)
    -- Line: 402
    -- upvalues: ContextActionService (val), CloseOverlay (val), SetDetailsInformation (val), SetTryingOnInfo (val)
    -- upvalues: GuiService (val)
    local ButtonB = Enum.KeyCode.ButtonB
    local Escape = Enum.KeyCode.Escape
    local ButtonStart = Enum.KeyCode.ButtonStart

    ContextActionService:BindCoreAction(
        "BackButtonInspectMenu",
        function(a1_2, a2, a3)
            -- Line: 403
            -- upvalues: a1 (val), CloseOverlay (upval), SetDetailsInformation (upval), SetTryingOnInfo (upval)
            -- upvalues: GuiService (upval)
            if a2 == Enum.UserInputState.End and a3.KeyCode == Enum.KeyCode.ButtonB then
                local v1 = a1.state.store:getState()
                local viewingDetails = v1.detailsInformation.viewingDetails

                if not v1.overlay then
                    if not viewingDetails then
                        GuiService:CloseInspectMenu()
                    else
                        a1.state.store:dispatch((SetDetailsInformation(false, nil)))
                        a1.state.store:dispatch((SetTryingOnInfo(false, nil)))
                    end
                elseif v1.overlay.overlay ~= nil then
                    a1.state.store:dispatch((CloseOverlay()))
                elseif not viewingDetails then
                    GuiService:CloseInspectMenu()
                else
                    a1.state.store:dispatch((SetDetailsInformation(false, nil)))
                    a1.state.store:dispatch((SetTryingOnInfo(false, nil)))
                end

                return Enum.ContextActionResult.Sink
            end

            if a2 == Enum.UserInputState.Begin and a3.KeyCode == Enum.KeyCode.Escape then
                GuiService:CloseInspectMenu()
                return Enum.ContextActionResult.Pass
            end

            if a3.KeyCode ~= Enum.KeyCode.ButtonStart then
                return Enum.ContextActionResult.Sink
            end

            GuiService:CloseInspectMenu()

            return Enum.ContextActionResult.Pass
        end,
        false,
        ButtonB,
        Escape,
        ButtonStart
    )
end

return v1