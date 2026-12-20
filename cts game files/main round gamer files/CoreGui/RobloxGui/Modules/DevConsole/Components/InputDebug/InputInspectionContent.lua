-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.InputDebug.InputInspectionContent
-- Decompile time: 2.33 ms

local CorePackages = game:GetService("CorePackages")
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local InputDebugTable = require(script.Parent.InputDebugTable)
local InputDebugUtils = require(script.Parent.InputDebugUtils)
local InputDebugConstants = require(script.Parent.InputDebugConstants)
local Root = Foundation.Accordion.Root
local Item = Foundation.Accordion.Item
local Text = Foundation.Text
local View = Foundation.View

local function section(a1, a2, a3)
    -- Line: 22
    -- upvalues: React (val), Item (val)
    -- types: a1: string, a2: number, a3: table
    return React.createElement(
        Item,
        {isExpanded = true, id = a1, text = a1, LayoutOrder = a2},
        a3
    )
end

return function(a1)
    -- Line: 31
    -- upvalues: InputDebugUtils (val), React (val), Root (val), View (val), Text (val), InputDebugTable (val)
    -- upvalues: InputDebugConstants (val), Item (val)
    -- types: a1: table
    local v1 = InputDebugUtils.buildInspectionDisplay(a1.keys, a1.mice, a1.gamepads)
    return React.createElement(
        Root,
        nil,
        {
            Keyboard = React.createElement(
                Item,
                {id = "Keyboard State", text = "Keyboard State", isExpanded = true, LayoutOrder = 1},
                {
                    Body = React.createElement(
                        View,
                        {tag = "col gap-small size-full-0 auto-y"},
                        {
                            KeysPressed = React.createElement(
                                Text,
                                {
                                    tag = "size-full-0 auto-y text-label-medium text-align-x-left content-emphasis",
                                    LayoutOrder = 1,
                                    Text = v1.keysPressed,
                                }
                            ),
                            KeyTable = React.createElement(
                                InputDebugTable,
                                {
                                    layoutOrder = 2,
                                    headers = v1.keyHeaders,
                                    cellWidths = InputDebugConstants.KeyCellWidths,
                                    rows = v1.keyRows,
                                    emptyText = v1.keyEmptyText,
                                }
                            ),
                        }
                    ),
                }
            ),
            Mouse = React.createElement(
                Item,
                {id = "Mouse State", text = "Mouse State", isExpanded = true, LayoutOrder = 2},
                {
                    MouseTable = React.createElement(
                        InputDebugTable,
                        {
                            headers = v1.mouseHeaders,
                            cellWidths = InputDebugConstants.MouseCellWidths,
                            rows = v1.mouseRows,
                            emptyText = v1.miceEmptyText,
                        }
                    ),
                }
            ),
            Gamepad = React.createElement(
                Item,
                {id = "Gamepad State", text = "Gamepad State", isExpanded = true, LayoutOrder = 3},
                {
                    GamepadTable = React.createElement(
                        InputDebugTable,
                        {
                            headers = v1.gamepadHeaders,
                            cellWidths = InputDebugConstants.GamepadCellWidths,
                            rows = v1.gamepadRows,
                            emptyText = v1.gamepadsEmptyText,
                        }
                    ),
                }
            ),
        }
    )
end