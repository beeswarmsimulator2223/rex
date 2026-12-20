-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.Container
-- Decompile time: 7.47 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local InitialView = require(Parent.Components.InitialView)
local AssetDetails = require(Parent.Components.AssetDetails)
local CloseButton = require(Parent.Components.CloseButton)
local Overlay = require(Parent.Components.Overlay)
local NoInventoryNotice = require(Parent.Components.NoInventoryNotice)
local Colors = require(Parent.Colors)
local Constants = require(Parent.Constants)
local Signals = require(CorePackages.Packages.Signals)
local Display = require(CorePackages.Workspace.Packages.Display)
local Modules = game:GetService("CoreGui").RobloxGui.Modules
local Theme = require(Modules.Settings.Theme)
local Constants_2 = require(Modules.TopBar.Constants)
local InspectAndBuyContext = require(Parent.Components.InspectAndBuyContext)
local v1 = Roact.PureComponent:extend("Container")

function v1.init(a1) -- Line: 26; upvalues: Roact (val), Signals (val), Display (val)
    a1.frameRef = Roact.createRef()
    a1.lastSavedSelectedCoreGui = nil
    a1.disposeUiScaleEffect = Signals.createEffect(function(a1_2) -- Line: 29; upvalues: Display (upval), a1 (val)
        a1:setState({UiScale = (Display.GetDisplayStore(a1_2)).getUIScale(a1_2)})
    end)
end

function v1.didMount(a1) -- Line: 37; upvalues: GuiService (val)
    local gamepadEnabled = a1.props.gamepadEnabled
    a1.selectedCoreObjectChangedSignal = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
        -- Line: 40
        -- upvalues: a1 (val), GuiService (upval)
        if a1.props.visible and GuiService.SelectedCoreObject then
            a1.lastSavedSelectedCoreGui = GuiService.SelectedCoreObject
        end
    end)

    if gamepadEnabled then
        GuiService:AddSelectionParent("InspectMenu", a1.frameRef.current)
    end
end

function v1.didUpdate(a1, a2) -- Line: 52; upvalues: GuiService (val)
    local visible = a1.props.visible
    local gamepadEnabled = a1.props.gamepadEnabled

    if not visible or not gamepadEnabled then
        if gamepadEnabled then
            if not visible then
                GuiService:RemoveSelectionGroup("InspectMenu")
            end
        elseif a2.gamepadEnabled or not visible then
            GuiService:RemoveSelectionGroup("InspectMenu")
        end
    elseif a1.frameRef.current then
        GuiService:RemoveSelectionGroup("InspectMenu")
        GuiService:AddSelectionParent("InspectMenu", a1.frameRef.current)

        if a1.lastSavedSelectedCoreGui then
            GuiService.SelectedCoreObject = a1.lastSavedSelectedCoreGui
        end
    elseif gamepadEnabled then
        if not visible then
            GuiService:RemoveSelectionGroup("InspectMenu")
        end
    elseif a2.gamepadEnabled or not visible then
        GuiService:RemoveSelectionGroup("InspectMenu")
    end

    if visible and not a2.visible then
        GuiService.SelectedCoreObject = a1.lastSavedSelectedCoreGui
    end
end

function v1.willUnmount(a1) -- Line: 72; upvalues: GuiService (val)
    a1.selectedCoreObjectChangedSignal:disconnect()
    GuiService:RemoveSelectionGroup("InspectMenu")

    GuiService.SelectedCoreObject = nil

    if a1.disposeUiScaleEffect then
        a1.disposeUiScaleEffect()
    end
end

function v1.render(a1)
    -- Line: 81
    -- upvalues: Theme (val), Constants_2 (val), Roact (val), InspectAndBuyContext (val), Constants (val)
    -- upvalues: GuiService (val), Overlay (val), Colors (val), CloseButton (val), InitialView (val), AssetDetails (val)
    -- upvalues: NoInventoryNotice (val)
    local view = a1.props.view
    local localPlayerModel = a1.props.localPlayerModel
    local visible = a1.props.visible
    local u9 = Theme.UseInspectAndBuyPanel()
    local u14 = Constants_2.TopBarHeight * a1.state.UiScale
    local u19 = Constants_2.ScreenSideOffset * a1.state.UiScale

    return Roact.createElement(
        InspectAndBuyContext.Consumer,
        {
            render = function(a1_2)
                -- Line: 90
                -- upvalues: view (val), a1 (val), Roact (upval), u9 (val), u19 (val), Theme (upval), u14 (val)
                -- upvalues: visible (val), Constants (upval), GuiService (upval), Overlay (upval), Colors (upval)
                -- upvalues: CloseButton (upval), InitialView (upval), AssetDetails (upval), localPlayerModel (val)
                -- upvalues: NoInventoryNotice (upval)
                local v1 = a1_2[view]
                local v2 = v1.ContainerSize(a1.state.UiScale)
                local v3 = v1.ContainerPosition(a1.state.UiScale)
                local createElement = Roact.createElement
                local v4 = {}
                local new = UDim2.new
                local Offset = if not u9 then u14 else Theme.DefaultCornerRadius.Offset
                v4.Size = new(1, if not u9 then 0 else u19 * -2, 1, Offset)
                v4.Position = UDim2.new(0, if not u9 then 0 else u19, 0, if not u9 then -u14 else 0)
                v4.BackgroundColor3 = v1.ContainerBackgroundColor
                v4.BackgroundTransparency = v1.ContainerBackgroundTransparency
                v4.Visible = visible
                v4.Selectable = false
                v4.AutoButtonColor = false
                v4.AutoLocalize = false

                v4[Roact.Event.Activated] = function()
                    -- Line: 114
                    -- upvalues: view (upval), Constants (upval), GuiService (upval)
                    if view == Constants.View.Wide then
                        GuiService:CloseInspectMenu()
                    end
                end

                local v5 = {
                    UICorner = if not u9 then
                        nil
                    else
                        Roact.createElement(
                            "UICorner",
                            {CornerRadius = Theme.DefaultCornerRadius}
                        ),
                    Overlay = Roact.createElement(Overlay),
                }
                local createElement_3 = Roact.createElement
                local v6 = {
                    AnchorPoint = v1.ContainerAnchorPoint,
                    Size = v2,
                    Position = v3,
                    BackgroundColor3 = Colors.Carbon,
                    BorderSizePixel = 0,
                    Active = true,
                    AutoButtonColor = false,
                    Selectable = false,
                }
                v6[Roact.Ref] = a1.frameRef
                local v7 = {}
                local UseContainerAspectRatio = v1.UseContainerAspectRatio
                    and Roact.createElement(
                        "UIAspectRatioConstraint",
                        {AspectRatio = v1.ContainerAspectRatio}
                    )
                v7.AspectRatioConstraint = UseContainerAspectRatio
                v7.CloseButton = Roact.createElement(CloseButton)
                v7.InitialView = Roact.createElement(InitialView)
                v7.AssetDetails = Roact.createElement(
                    AssetDetails,
                    {localPlayerModel = localPlayerModel}
                )
                v7.NoInventoryNotice = Roact.createElement(NoInventoryNotice)
                v5.MainContainer = createElement_3("ImageButton", v6, v7)

                return createElement("ImageButton", v4, v5)
            end,
        }
    )
end

return RoactRodux.UNSTABLE_connect2(function(a1, a2) -- Line: 153
    return {view = a1.view, visible = a1.visible, gamepadEnabled = a1.gamepadEnabled}
end)(v1)