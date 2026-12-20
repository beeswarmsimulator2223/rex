-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.PlayerContextualMenu
-- Decompile time: 4.38 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local t = InGameMenuDependencies.t
local BaseMenu = UIBlox.App.Menu.BaseMenu
local Parent_2 = script.Parent.Parent
local FocusHandler = require(script.Parent.Connection.FocusHandler)
local RootedConnection = require(script.Parent.Connection.RootedConnection)
local Flags = Parent_2.Flags
local GetFFlagIGMGamepadSelectionHistory = require(Flags.GetFFlagIGMGamepadSelectionHistory)
local v1 = Roact.PureComponent:extend("PlayerContextualMenu")
v1.validateProps = t.strictInterface({
    moreActions = t.table,
    actionWidth = t.number,
    xOffset = t.number,
    yOffset = t.number,
    onClose = t.callback,
    canCaptureFocus = t.boolean,
})

function v1.init(a1) -- Line: 36; upvalues: Roact (val)
    a1.firstOptionRef = Roact.createRef()
    a1.containerRef = Roact.createRef()
end

function v1:renderContextualMenuFocusHandler(a2, a3)
    -- Line: 41
    -- upvalues: Roact (val), FocusHandler (val), ContextActionService (val), GuiService (val)
    -- upvalues: GetFFlagIGMGamepadSelectionHistory (val)
    return Roact.createElement(
        FocusHandler,
        {
            isFocused = self.props.canCaptureFocus and a2,
            didFocus = function(a1)
                -- Line: 47
                -- upvalues: ContextActionService (upval), self (val), GuiService (upval)
                -- upvalues: GetFFlagIGMGamepadSelectionHistory (upval)
                local v1 = ContextActionService
                local ButtonB = Enum.KeyCode.ButtonB

                v1:BindCoreAction(
                    "player_contextual_menu_close_action",
                    function(a1, a2) -- Line: 48; upvalues: self (upval)
                        if a2 == Enum.UserInputState.End and self.props.onClose then
                            self.props.onClose()
                            return Enum.ContextActionResult.Sink
                        end

                        return Enum.ContextActionResult.Pass
                    end,
                    false,
                    ButtonB
                )

                GuiService:RemoveSelectionGroup("player_contextual_menu_selection_parent")
                GuiService:AddSelectionParent("player_contextual_menu_selection_parent", (self.containerRef:getValue()))

                if GetFFlagIGMGamepadSelectionHistory() then
                    GuiService.SelectedCoreObject = a1 or self.firstOptionRef:getValue()
                    return
                end

                GuiService.SelectedCoreObject = self.firstOptionRef:getValue()
            end,
            didBlur = function() -- Line: 68; upvalues: ContextActionService (upval)
                ContextActionService:UnbindCoreAction("player_contextual_menu_close_action")
            end,
        },
        a3
    )
end

function v1.render(a1) -- Line: 74; upvalues: Roact (val), CoreGui (val), RootedConnection (val), BaseMenu (val)
    return Roact.createElement(
        Roact.Portal,
        {target = CoreGui},
        {
            InGameMenuContextGui = Roact.createElement(
                "ScreenGui",
                {DisplayOrder = 2, ZIndexBehavior = Enum.ZIndexBehavior.Sibling},
                {
                    RootedConnection = Roact.createElement(
                        RootedConnection,
                        {
                            render = function(a1_2) -- Line: 84; upvalues: a1 (val), Roact (upval), BaseMenu (upval)
                                local v1 = {}
                                local createElement = Roact.createElement
                                local v2 = {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1}
                                v2[Roact.Ref] = a1.containerRef
                                v1.MoreActionsMenu = createElement(
                                    "Frame",
                                    v2,
                                    {
                                        BaseMenu = Roact.createElement(
                                            BaseMenu,
                                            {
                                                buttonProps = a1.props.moreActions,
                                                setFirstItemRef = a1.firstOptionRef,
                                                width = UDim.new(0, a1.props.actionWidth),
                                                position = UDim2.fromOffset(a1.props.xOffset, a1.props.yOffset),
                                            }
                                        ),
                                    }
                                )

                                return a1:renderContextualMenuFocusHandler(a1_2, v1)
                            end,
                        }
                    ),
                }
            ),
        }
    )
end

return v1