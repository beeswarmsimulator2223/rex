-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteModal
-- Decompile time: 17.63 ms

local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local GameInvite = script:FindFirstAncestor("GameInvite")
local Components = GameInvite.Components
local Context = GameInvite.Context
local Actions = GameInvite.State.Actions
local Parent = GameInvite.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local ReactRoblox = require(Parent.ReactRoblox)
local Promise = require(Parent.Promise)
local GetGameNameAndDescription = require(Parent.GameDetailRodux).GetGameNameAndDescription
local InputHandlers = require(Parent.InputHandlers)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum

require(GameInvite.gameInviteModalType)

local GameInviteModalManager = require(GameInvite.GameInviteModalManager)
local GameInviteModalLayoutProvider = require(Context.GameInviteModalLayoutProvider)
local GameInviteModalWindow = require(Components.GameInviteModalWindow)
local GameInviteContentWrapper = require(Components.GameInviteContentWrapper)
local GameInviteDependencies = require(GameInvite.GameInviteDependencies)
local GameInviteConstants = require(GameInvite.GameInviteConstants)
local ResetUserInviteStatus = require(Actions.ResetUserInviteStatus)
local VrCompatibility = require(Parent.VrCompatibility)
local VRReadyWrapper = VrCompatibility.VRReadyWrapper
local VRConstants = VrCompatibility.VRConstants
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local networkImpl = GameInviteDependencies.networkImpl
local SharedFlags = require(Parent.SharedFlags)
local FFlagUseSignalsForGameInvitesStatus = SharedFlags.FFlagUseSignalsForGameInvitesStatus
local GetGameInvitesStatusStore = if not FFlagUseSignalsForGameInvitesStatus then
    nil
else
    require(Parent.NotificationsCommon).GetGameInvitesStatusStore
local GetFFlagEnableGameInviteModalVRSupport = SharedFlags.GetFFlagEnableGameInviteModalVRSupport
local isInExperienceUIVREnabled = require(Parent.SharedExperimentDefinition).isInExperienceUIVREnabled
local FFlagEnableInExperienceUIPCVRFix = SharedFlags.FFlagEnableInExperienceUIPCVRFix
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local useInviteFriendsAreaBesideSideSheet = require(GameInvite.utils.useInviteFriendsAreaBesideSideSheet)
local u113 = nil
local UIManager = nil
local PanelType = nil
local useStyleSheet = nil

if isInExperienceUIVREnabled then
    u113 = require(Parent.Responsive)
    useStyleSheet = if not FFlagEnableInExperienceUIPCVRFix then
        nil
    else
        require(Parent.Foundation).Hooks.useStyleSheet
    local VrSpatialUi = require(Parent.VrSpatialUi)
    UIManager = VrSpatialUi.UIManager
    PanelType = VrSpatialUi.Constants.PanelType
end

local u127 = {}
u127[FocusNavigationEventNameEnum.NavigateBack] = {
    handler = InputHandlers.onRelease(function(a1) -- Line: 67; upvalues: GameInviteModalManager (val)
        GameInviteModalManager:closeModal()
        a1:cancel()
    end),
}

return function(a1)
    -- Line: 78
    -- upvalues: React (val), RunService (val), GameInviteConstants (val), useDispatch (val)
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), useInviteFriendsAreaBesideSideSheet (val)
    -- upvalues: isInExperienceUIVREnabled (val), u113 (ref), FFlagEnableInExperienceUIPCVRFix (val)
    -- upvalues: useStyleSheet (ref), FFlagUseSignalsForGameInvitesStatus (val), GetGameInvitesStatusStore (val)
    -- upvalues: ResetUserInviteStatus (val), GameInviteModalManager (val), GuiService (val), Promise (val)
    -- upvalues: RobloxReplicatedStorage (val), GetGameNameAndDescription (val), networkImpl (val), Parent (val)
    -- upvalues: GameInviteModalWindow (val), GameInviteContentWrapper (val)
    -- upvalues: GetFFlagEnableGameInviteModalVRSupport (val), VRReadyWrapper (val), VRConstants (val)
    -- upvalues: GameInviteModalLayoutProvider (val), FocusNavigableSurfaceWrapper (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u127 (val), UIManager (ref), PanelType (ref)
    -- upvalues: ReactRoblox (val)
    -- types: a1: table
    local u4, u5 = React.useState(false)
    local v1, u10 = React.useState(false)
    local v2, u15 = React.useState({})
    local u19, u20 = React.useState({})
    local u24, u25 = React.useState("")
    local u30 = not RunService:IsStudio()
    local u36 = a1.renderLocation == GameInviteConstants.RenderLocation.CoreScripts
    local u43 = a1.renderLocation == GameInviteConstants.RenderLocation.UniversalApp
    local u45 = useDispatch()
    local v3 = if not FFlagKeepSideSheetOpenBesideMenu then nil else useInviteFriendsAreaBesideSideSheet()
    local v4 = nil
    local v5 = nil

    if isInExperienceUIVREnabled then
        v4 = u113.useIsSpatial()
        v5 = if not FFlagEnableInExperienceUIPCVRFix then nil else useStyleSheet()
    end

    local function u62(a1, a2, a3)
        -- Line: 101
        -- upvalues: u5 (val), u10 (val), u15 (val), FFlagUseSignalsForGameInvitesStatus (upval), u43 (val)
        -- upvalues: GetGameInvitesStatusStore (upval), u45 (val), ResetUserInviteStatus (upval)
        u5(a1)
        u10(a2 or false)

        if a3 then
            u15(a3)
        end

        if FFlagUseSignalsForGameInvitesStatus then
            if u43 and not a1 then
                GetGameInvitesStatusStore(false).reset()
                return
            end

            return
        end

        if u43 and not a1 and u45 then
            u45(ResetUserInviteStatus())
        end
    end

    React.useEffect(
        function() -- Line: 118; upvalues: GameInviteModalManager (upval), u62 (val)
            local u6 = GameInviteModalManager.ToggleGameInviteModalEvent.Event:Connect(u62)
            return function() -- Line: 120; upvalues: u6 (val)
                u6:Disconnect()
            end
        end,
        {}
    )

    local v6 = {u4, u36}
    React.useEffect(
        function()
            -- Line: 126
            -- upvalues: u36 (val), GuiService (upval), u4 (val), FFlagKeepSideSheetOpenBesideMenu (upval)
            -- upvalues: GameInviteModalManager (upval)
            if not u36 then
                return function() -- Line: 141
                end
            end

            local u6 = GuiService.MenuOpened:Connect(function()
                -- Line: 128
                -- upvalues: u4 (upval), FFlagKeepSideSheetOpenBesideMenu (upval), GameInviteModalManager (upval)
                if u4 then
                    if FFlagKeepSideSheetOpenBesideMenu then
                        GameInviteModalManager:closeModalKeepingSideSheet()
                        return
                    end

                    GameInviteModalManager:closeModal()
                end
            end)

            return function() -- Line: 137; upvalues: u6 (val)
                u6:Disconnect()
            end
        end,
        v6
    )

    v6 = {u4}
    React.useEffect(
        function()
            -- Line: 146
            -- upvalues: u30 (val), u4 (val), u36 (val), u24 (val), Promise (upval), RobloxReplicatedStorage (upval)
            -- upvalues: u25 (val), GetGameNameAndDescription (upval), u19 (val), networkImpl (upval), u20 (val)
            if u30 and u4 and u36 then
                if u24 == "" then
                    (Promise.try(function() -- Line: 150; upvalues: RobloxReplicatedStorage (upval)
                        return RobloxReplicatedStorage:WaitForChild("GetServerType", 2):InvokeServer()
                    end)):andThen(function(a1) -- Line: 153; upvalues: u25 (upval)
                        u25(a1)
                    end)
                end

                if GetGameNameAndDescription and not u19.Created then
                    (GetGameNameAndDescription(networkImpl, game.GameId)):andThen(function(a1)
                        -- Line: 159
                        -- upvalues: u20 (upval)
                        u20(a1)
                    end)
                end
            end
        end,
        v6
    )

    if not u4 then
        return nil
    end

    local displayOrder = if not v3 then
        a1.displayOrder
    else
        require(Parent.InExperienceSideSheetStore.Constants).SideSheetDisplayOrder + 1
    local v7 = React.createElement(
        GameInviteModalWindow,
        {},
        {
            GameInviteModalContentWrapper = React.createElement(
                GameInviteContentWrapper,
                {
                    options = v2,
                    serverType = u24,
                    gameDetails = u19,
                    isLoading = v1,
                    isCoreScript = u36,
                    disableSelectionParentManagement = u43,
                    hideCloseButton = v2.hideCloseButton,
                }
            ),
        }
    )

    if GetFFlagEnableGameInviteModalVRSupport() and u43 then
        return React.createElement(
            VRReadyWrapper,
            {
                component = "ScreenGui",
                props = {
                    IgnoreGuiInset = true,
                    DisplayOrder = displayOrder,
                    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                    Name = GameInviteConstants.ParentComponentName,
                },
                vrProps = {
                    panelName = "GameInviteMenu",
                    partSize = VRConstants.MainScreenSize,
                    offset = (CFrame.new(VRConstants.MainScreenPosition))
                        * CFrame.fromEulerAnglesXYZ(0, -3.141592653589793, 0),
                    virtualScreenSize = VRConstants.MainScreenResolution,
                    curvature = VRConstants.MainScreenCurvature,
                },
            },
            {
                GameInviteModalLayoutProvider = React.createElement(
                    GameInviteModalLayoutProvider,
                    {isCoreScript = u36},
                    {
                        ModalWindowContainer = if not u43 then
                            v7
                        else
                            React.createElement(
                                FocusNavigableSurfaceWrapper,
                                {
                                    isAutoFocusRoot = true,
                                    isIsolated = true,
                                    isFocusable = true,
                                    surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                                    customEventHandlers = u127,
                                },
                                {ModalWindowContainer = v7}
                            ),
                    }
                ),
            }
        )
    end

    if isInExperienceUIVREnabled and v4 then
        v6 = (UIManager.getInstance()):getPanelObject(PanelType.MoreMenu)
        local v8 = if not FFlagEnableInExperienceUIPCVRFix then
            nil
        else
            (UIManager.getInstance()):getPanelSizeInPixel(PanelType.MoreMenu)
        local createPortal = ReactRoblox.createPortal
        local v9 = {
            FoundationStyleLink = if not FFlagEnableInExperienceUIPCVRFix then
                nil
            else
                React.createElement(
                    "StyleLink",
                    {StyleSheet = v5}
                ),
        }
        local createElement_7 = React.createElement
        local v10 = {}
        local createElement_8 = React.createElement
        local v11 = {
            GameInviteModalContentWrapper = React.createElement(
                GameInviteContentWrapper,
                {
                    options = v2,
                    serverType = u24,
                    gameDetails = u19,
                    isLoading = v1,
                    isCoreScript = u36,
                }
            ),
        }
        v10.ModalWindowContainer = createElement_8(
            GameInviteModalWindow,
            {isSpatialPanel = if not FFlagKeepSideSheetOpenBesideMenu then nil else true},
            v11
        )
        v9.GameInviteModalLayoutProvider = createElement_7(
            GameInviteModalLayoutProvider,
            {
                isCoreScript = u36,
                screenSizeOverride = if not FFlagEnableInExperienceUIPCVRFix then nil else v8,
            },
            v10
        )

        return createPortal(v9, v6)
    end

    return React.createElement(
        "ScreenGui",
        {
            IgnoreGuiInset = true,
            DisplayOrder = displayOrder,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            Name = GameInviteConstants.ParentComponentName,
        },
        {
            GameInviteModalLayoutProvider = React.createElement(
                GameInviteModalLayoutProvider,
                {isCoreScript = u36},
                {
                    ModalWindowContainer = if not u43 then
                        v7
                    else
                        React.createElement(
                            FocusNavigableSurfaceWrapper,
                            {
                                isAutoFocusRoot = true,
                                isFocusable = true,
                                isIsolated = true,
                                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                                customEventHandlers = u127,
                            },
                            {ModalWindowContainer = v7}
                        ),
                }
            ),
        }
    )
end