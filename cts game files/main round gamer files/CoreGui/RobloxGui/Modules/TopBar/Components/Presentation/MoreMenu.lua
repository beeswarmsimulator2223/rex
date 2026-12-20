-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.MoreMenu
-- Decompile time: 13.92 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local ContextActionService = game:GetService("ContextActionService")
local VRService = game:GetService("VRService")
local StarterGui = game:GetService("StarterGui")

require(CorePackages.Packages.Signals)
require(CorePackages.Workspace.Packages.Display)

local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Signals = require(CorePackages.Packages.Signals)
local Display = require(CorePackages.Workspace.Packages.Display)
local ContextualMenu = UIBlox.App.Menu.ContextualMenu
local MenuDirection = UIBlox.App.Menu.MenuDirection
local Images = UIBlox.App.ImageSet.Images
local withStyle = UIBlox.Core.Style.withStyle
local Parent = script.Parent.Parent.Parent
local Actions = Parent.Actions
local SetKeepOutArea = require(Actions.SetKeepOutArea)
local RemoveKeepOutArea = require(Actions.RemoveKeepOutArea)
local SetMoreMenuOpen = require(Actions.SetMoreMenuOpen)
local Analytics = require(Parent.Analytics)
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagTopBarSignalizeKeepOutAreas = CoreGuiCommon.Flags.FFlagTopBarSignalizeKeepOutAreas
local FFlagTopBarSignalizeScreenSize = CoreGuiCommon.Flags.FFlagTopBarSignalizeScreenSize
local u101 = require(Parent.Flags.GetFFlagEnableTopBarAnalytics)()
local Constants = require(Parent.Constants)
local InputType = Constants.InputType
local IconButton = require(script.Parent.IconButton)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Modules = RobloxGui.Modules
local TenFootInterface = require(Modules.TenFootInterface)
local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
local EmotesMenuMaster = require(Modules.EmotesMenu.EmotesMenuMaster)
local FFlagEnableNewBackpack = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableNewBackpack
local Features = if not FFlagEnableNewBackpack then
    nil
else
    require(CorePackages.Workspace.Packages.System).Features
local BackpackScript = if FFlagEnableNewBackpack then nil else require(Modules.BackpackScript)
local ChatSelector = require(Modules.ChatSelector)
local PlayerListManager = require(Modules.PlayerList.PlayerListManager)
local Constants_2 = require(Modules.EmotesMenu.Constants)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local ExternalEventConnection = require(CorePackages.Workspace.Packages.RoactUtils).ExternalEventConnection
local FFlagMountCoreGuiBackpack = require(Modules.Flags.FFlagMountCoreGuiBackpack)
local u179 = Images["icons/controls/emoteOn"]
local u180 = Images["icons/controls/emoteOff"]
local v1 = Roact.PureComponent:extend("MoreMenu")
v1.validateProps = t.strictInterface({
    layoutOrder = t.integer,
    moreMenuOpen = t.boolean,
    setMoreMenuOpen = t.callback,
    screenSize = if not FFlagTopBarSignalizeScreenSize then t.Vector2 else nil,
    isSmallTouchDevice = t.boolean,
    topBarEnabled = t.boolean,
    leaderboardEnabled = t.boolean,
    emotesEnabled = t.boolean,
    backpackEnabled = if not FFlagMountCoreGuiBackpack then t.boolean else nil,
    leaderboardOpen = t.boolean,
    backpackOpen = t.boolean,
    emotesOpen = t.boolean,
    setKeepOutArea = if not FFlagTopBarSignalizeKeepOutAreas then t.callback else nil,
    removeKeepOutArea = if not FFlagTopBarSignalizeKeepOutAreas then t.callback else nil,
})

function v1.init(a1)
    -- Line: 110
    -- upvalues: Roact (val), u101 (val), Analytics (val), Signals (val), Display (val), FFlagMountCoreGuiBackpack (val)
    -- upvalues: StarterGui (val), FFlagTopBarSignalizeKeepOutAreas (val), CoreGuiCommon (val)
    -- upvalues: FFlagTopBarSignalizeScreenSize (val)
    a1.rootRef = Roact.createRef()

    if u101 then
        a1.analytics = Analytics.default
    end

    a1.disposeUiScaleEffect = Signals.createEffect(function(a1_2) -- Line: 115; upvalues: Display (upval), a1 (val)
        a1:setState({UiScale = (Display.GetDisplayStore(a1_2)).getUIScale(a1_2)})
    end)

    if not FFlagMountCoreGuiBackpack then
        a1:setState({vrShowMenuIcon = false})
    else
        a1:setState({
            vrShowMenuIcon = false,
            mountBackpack = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Backpack),
        })

        StarterGui.CoreGuiChangedSignal:Connect(function(a1_2, a2)
            -- Line: 128
            -- upvalues: a1 (val)
            -- types: a2: boolean
            if a1_2 == Enum.CoreGuiType.Backpack or a1_2 == Enum.CoreGuiType.All then
                a1:setState({mountBackpack = a2})
            end
        end)
    end

    a1.chatWasHidden = false
    a1.boundAction = false

    function a1.moreButtonActivated() -- Line: 145; upvalues: a1 (val)
        a1.props.setMoreMenuOpen(not a1.props.moreMenuOpen)

        if a1.analytics then
            a1.analytics:onMoreMenuActivated()
        end
    end

    if FFlagTopBarSignalizeKeepOutAreas then
        a1.keepOutAreasStore = CoreGuiCommon.Stores.GetKeepOutAreasStore(false)
    end

    if FFlagTopBarSignalizeScreenSize then
        local getViewportSize = (Display.GetDisplayStore(false)).getViewportSize
        a1.disposeScreenSize = Signals.createEffect(function(a1_2)
            -- Line: 159
            -- upvalues: a1 (val), getViewportSize (val)
            a1:setState({screenSize = getViewportSize(a1_2)})
        end)
    end
end

function v1.willUnmount(a1) -- Line: 167; upvalues: FFlagTopBarSignalizeScreenSize (val)
    if FFlagTopBarSignalizeScreenSize then
        a1.disposeScreenSize()
    end

    if a1.disposeUiScaleEffect then
        a1.disposeUiScaleEffect()
    end
end

function v1:renderWithStyle(a2)
    -- Line: 176
    -- upvalues: RobloxTranslator (val), VRService (val), RobloxGui (val), PlayerListManager (val), u179 (val)
    -- upvalues: u180 (val), Constants_2 (val), EmotesMenuMaster (val), ChatSelector (val)
    -- upvalues: FFlagMountCoreGuiBackpack (val), FFlagEnableNewBackpack (val), Features (val), BackpackScript (val)
    -- upvalues: FFlagTopBarSignalizeScreenSize (val), TenFootInterface (val), FFlagTopBarSignalizeKeepOutAreas (val)
    -- upvalues: Constants (val), Roact (val), IconButton (val), ContextualMenu (val), MenuDirection (val)
    -- upvalues: ExternalEventConnection (val), VRHub (val)
    local screenSize, v1
    local v2 = {}
    local u23 = false

    if self.props.leaderboardEnabled then
        v1 = "rbxasset://textures/ui/TopBar/leaderboardOn.png"

        if not self.props.leaderboardOpen then
            v1 = "rbxasset://textures/ui/TopBar/leaderboardOff.png"
        end

        table.insert(
            v2,
            {
                icon = v1,
                text = RobloxTranslator:FormatByKey("CoreScripts.TopBar.Leaderboard"),
                onActivated = function()
                    -- Line: 189
                    -- upvalues: self (val), VRService (upval), RobloxGui (upval), PlayerListManager (upval)
                    local leaderboardOpen = self.props.leaderboardOpen

                    if not VRService.VREnabled then
                        PlayerListManager:SetVisibility(not (PlayerListManager:GetSetVisible()))
                        self.props.setMoreMenuOpen(false)
                    else
                        require(RobloxGui.Modules.InGameMenu).openPlayersPage()
                    end

                    if self.analytics then
                        self.analytics:onLeaderboardActivated(not leaderboardOpen)
                    end
                end,
            }
        )

        u23 = true
    end

    if self.props.emotesEnabled then
        v1 = u179

        if not self.props.emotesOpen then
            v1 = u180
        end

        local EmoteMenuOpenKey = Constants_2.EmoteMenuOpenKey
        table.insert(
            v2,
            {
                icon = v1,
                text = RobloxTranslator:FormatByKey("CoreScripts.TopBar.Emotes"),
                onActivated = function() -- Line: 217; upvalues: EmotesMenuMaster (upval), self (val), ChatSelector (upval)
                    if not EmotesMenuMaster:isOpen() then
                        if self.chatWasHidden then
                            ChatSelector:SetVisible(true)

                            self.chatWasHidden = false
                        end

                        EmotesMenuMaster:open()
                    else
                        EmotesMenuMaster:close()
                    end

                    self.props.setMoreMenuOpen(false)

                    if self.analytics then
                        self.analytics:onEmotesActivated((EmotesMenuMaster:isOpen()))
                    end
                end,
            }
        )

        u23 = true
    end

    local mountBackpack = if not FFlagMountCoreGuiBackpack then
        self.props.backpackEnabled
    else
        self.state.mountBackpack

    if mountBackpack then
        local v3 = "rbxasset://textures/ui/TopBar/inventoryOn.png"

        if not self.props.backpackOpen then
            v3 = "rbxasset://textures/ui/TopBar/inventoryOff.png"
        end

        table.insert(
            v2,
            {
                icon = v3,
                text = RobloxTranslator:FormatByKey("CoreScripts.TopBar.Inventory"),
                onActivated = function()
                    -- Line: 252
                    -- upvalues: FFlagEnableNewBackpack (upval), Features (upval), self (val), BackpackScript (upval)
                    if not FFlagEnableNewBackpack then
                        BackpackScript:OpenClose()
                        self.props.setMoreMenuOpen(false)

                        if self.analytics then
                            self.analytics:onInventoryActivated(BackpackScript.IsOpen)
                        end

                        return
                    end

                    Features.toggleVisibility(Features.FeatureName.Backpack)
                    self.props.setMoreMenuOpen(false)

                    if not self.analytics then
                        return
                    end

                    self.analytics:onInventoryActivated((Features.getVisibility(Features.FeatureName.Backpack)))
                end,
            }
        )

        u23 = true
    end

    local v4 = UDim2.new(0, 324, 0, (if not FFlagTopBarSignalizeScreenSize then self.props.screenSize else self.state.screenSize).Y)

    if screenSize.X < 450 then
        v4 = UDim2.new(0, screenSize.X - 24, 0, screenSize.Y)
    end

    local v5 = "rbxasset://textures/ui/TopBar/moreOn.png"

    if not self.props.moreMenuOpen then
        v5 = "rbxasset://textures/ui/TopBar/moreOff.png"
    end

    local topBarEnabled = not TenFootInterface:IsEnabled()

    if topBarEnabled then
        topBarEnabled = self.props.topBarEnabled

        if topBarEnabled then
            topBarEnabled = u23

            if topBarEnabled then
                topBarEnabled = not VRService.VREnabled
            end
        end
    end

    local function v6(a1)
        -- Line: 288
        -- upvalues: topBarEnabled (val), FFlagTopBarSignalizeKeepOutAreas (upval), self (val), Constants (upval)
        if topBarEnabled and a1 then
            if FFlagTopBarSignalizeKeepOutAreas then
                self.keepOutAreasStore.setKeepOutArea(Constants.MoreMenuKeepOutAreaId, a1.AbsolutePosition, a1.AbsoluteSize)
                return
            end

            self.props.setKeepOutArea(Constants.MoreMenuKeepOutAreaId, a1.AbsolutePosition, a1.AbsoluteSize)

            return
        end

        if FFlagTopBarSignalizeKeepOutAreas then
            self.keepOutAreasStore.removeKeepOutArea(Constants.MoreMenuKeepOutAreaId)
            return
        end

        self.props.removeKeepOutArea(Constants.MoreMenuKeepOutAreaId)
    end

    if self.rootRef.current then
        v6(self.rootRef.current)
    end

    local createElement = Roact.createElement
    local v7 = {
        Visible = topBarEnabled,
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 32, 1, 0),
        LayoutOrder = self.props.layoutOrder,
        [Roact.Change.AbsoluteSize] = v6,
        [Roact.Change.AbsolutePosition] = v6,
    }
    v7[Roact.Ref] = self.rootRef

    return (createElement(
        "Frame",
        v7,
        {
            OpenButton = Roact.createElement(
                IconButton,
                {iconSize = 24, icon = v5, onActivated = self.moreButtonActivated}
            ),
            MoreMenuContainer = Roact.createElement(
                "Frame",
                {
                    ZIndex = 3,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(1, 12, 0, 0),
                    Size = v4,
                    AnchorPoint = Vector2.new(1, 0),
                },
                {
                    ContextualMenu = Roact.createElement(
                        ContextualMenu,
                        {
                            closeBackgroundVisible = false,
                            buttonProps = v2,
                            open = self.props.moreMenuOpen,
                            menuDirection = MenuDirection.Down,
                            openPositionY = UDim.new(0, Constants.TopBarHeight * self.state.UiScale + 12),
                            background = a2.Theme.BackgroundUIContrast,
                            screenSize = screenSize,
                            onDismiss = function() -- Line: 342; upvalues: self (val), PlayerListManager (upval)
                                self.props.setMoreMenuOpen(false)
                                PlayerListManager:SetMinimized(false)
                            end,
                        }
                    ),
                }
            ),
            ShowTopBarListener = Roact.createElement(
                ExternalEventConnection,
                {
                    event = VRHub.ShowTopBarChanged.Event,
                    callback = function() -- Line: 350; upvalues: self (val), VRService (upval), VRHub (upval), u23 (ref)
                        local v1 = {}
                        local VREnabled = VRService.VREnabled and VRHub.ShowTopBar and u23
                        v1.vrShowMenuIcon = VREnabled

                        self:setState(v1)
                    end,
                }
            ),
        }
    ))
end

function v1.render(a1) -- Line: 359; upvalues: withStyle (val)
    return withStyle(function(a1_2) -- Line: 360; upvalues: a1 (val)
        return a1:renderWithStyle(a1_2)
    end)
end

function v1:updateActionBound() -- Line: 365; upvalues: ContextActionService (val)
    if self.props.moreMenuOpen then
        local Escape = Enum.KeyCode.Escape
        ContextActionService:BindCoreAction(
            "CloseMoreMenuAction",
            function(a1, a2, a3) -- Line: 367; upvalues: self (val)
                if a2 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass
                end

                self.props.setMoreMenuOpen(false)

                return Enum.ContextActionResult.Sink
            end,
            false,
            Escape
        )

        self.boundAction = true

        return
    end

    if self.boundAction then
        ContextActionService:UnbindCoreAction("CloseMoreMenuAction")

        self.boundAction = false
    end
end

function v1.didUpdate(a1, a2, a3)
    -- Line: 383
    -- upvalues: PlayerListManager (val), FFlagTopBarSignalizeScreenSize (val), ChatSelector (val)
    if a1.props.moreMenuOpen ~= a2.moreMenuOpen then
        PlayerListManager:SetMinimized(a1.props.moreMenuOpen)
        a1:updateActionBound()

        local screenSize = if not FFlagTopBarSignalizeScreenSize then
            a1.props.screenSize
        else
            a1.state.screenSize

        if screenSize.X < 600 then
            if a1.props.moreMenuOpen and ChatSelector:GetVisibility() then
                a1.chatWasHidden = true
                ChatSelector:SetVisible(false)

                return
            end

            if not a1.props.moreMenuOpen and a1.chatWasHidden then
                ChatSelector:SetVisible(true)

                a1.chatWasHidden = false
            end
        end
    end
end

return RoactRodux.UNSTABLE_connect2(
    function(a1) -- Line: 404; upvalues: FFlagTopBarSignalizeScreenSize (val), FFlagMountCoreGuiBackpack (val)
        local v1 = {
            screenSize = if not FFlagTopBarSignalizeScreenSize then a1.displayOptions.screenSize else nil,
            moreMenuOpen = a1.moreMenu.open,
            isSmallTouchDevice = a1.displayOptions.isSmallTouchDevice,
            topBarEnabled = a1.displayOptions.topbarEnabled,
            leaderboardEnabled = a1.coreGuiEnabled[Enum.CoreGuiType.PlayerList],
        }
        local emotesEnabled = a1.moreMenu.emotesEnabled
            and a1.coreGuiEnabled[Enum.CoreGuiType.EmotesMenu]
        v1.emotesEnabled = emotesEnabled
        v1.backpackEnabled = if not FFlagMountCoreGuiBackpack then
            a1.coreGuiEnabled[Enum.CoreGuiType.Backpack]
        else
            nil
        v1.leaderboardOpen = a1.moreMenu.leaderboardOpen
        v1.backpackOpen = a1.moreMenu.backpackOpen
        v1.emotesOpen = a1.moreMenu.emotesOpen

        return v1
    end,
    function(a1)
        -- Line: 422
        -- upvalues: SetMoreMenuOpen (val), FFlagTopBarSignalizeKeepOutAreas (val), SetKeepOutArea (val)
        -- upvalues: RemoveKeepOutArea (val)
        return {
            setMoreMenuOpen = function(a1_2) -- Line: 424; upvalues: a1 (val), SetMoreMenuOpen (upval)
                return a1(SetMoreMenuOpen(a1_2))
            end,
            setKeepOutArea = if not FFlagTopBarSignalizeKeepOutAreas then
                function(a1_2, a2, a3) -- Line: 429; upvalues: a1 (val), SetKeepOutArea (upval)
                    return a1(SetKeepOutArea(a1_2, a2, a3))
                end
            else
                nil,
            removeKeepOutArea = if not FFlagTopBarSignalizeKeepOutAreas then
                function(a1_2) -- Line: 434; upvalues: a1 (val), RemoveKeepOutArea (upval)
                    return a1(RemoveKeepOutArea(a1_2))
                end
            else
                nil,
        }
    end
)(v1)