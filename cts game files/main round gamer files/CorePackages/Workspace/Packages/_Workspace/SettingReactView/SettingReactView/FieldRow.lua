-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SettingReactView.SettingReactView.FieldRow
-- Decompile time: 7.25 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent

require(Parent.SettingsService)

local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Field = require(Parent_2.Field)
local ReactUtils = require(Parent.ReactUtils)
local SignalsReact = require(Parent.SignalsReact)
local View = Foundation.View
local Text = Foundation.Text
local createNextOrder = ReactUtils.createNextOrder
local useTokens = Foundation.Hooks.useTokens
local Enums = Foundation.Enums
local ControlState = Enums.ControlState
local StateLayerAffordance = Enums.StateLayerAffordance

return function(a1)
    -- Line: 26
    -- upvalues: useTokens (val), createNextOrder (val), React (val), ControlState (val), SignalsReact (val), View (val)
    -- upvalues: StateLayerAffordance (val), Text (val), Field (val)
    local v1 = useTokens()
    local v2 = createNextOrder()
    local v3 = UDim2.fromScale(0.5, 1)
    local v4 = UDim2.fromScale(0.5, 1)
    local u13 = {Transparency = 0.9, Color3 = v1.Color.Extended.Gray.Gray_700.Color3}
    local u19 = {Transparency = 1, Color3 = u13.Color3}
    local v5, u25 = React.useBinding(u19)

    return React.createElement(
        View,
        {
            tag = "auto-y row size-full-1300 radius-medium",
            backgroundStyle = v5,
            onStateChanged = React.useCallback(
                function(a1) -- Line: 36; upvalues: u25 (val), ControlState (upval), u19 (val), u13 (val)
                    u25(if a1 ~= ControlState.Default then u13 else u19)
                end,
                {u25}
            ),
            stateLayer = {affordance = StateLayerAffordance.None},
            Visible = SignalsReact.useSignalBinding(a1.subscribeVisible),
            LayoutOrder = a1.layoutOrder,
        },
        {
            LabelContainer = React.createElement(
                View,
                {
                    tag = "auto-y gui-object-defaults col padding-left-small padding-y-large",
                    Size = v4,
                    LayoutOrder = v2(),
                },
                {
                    Label = React.createElement(
                        Text,
                        {
                            tag = "auto-y grow size-full-0 text-align-x-left text-wrap text-label-large",
                            LayoutOrder = v2(),
                            textStyle = v1.Color.Extended.White.White_100,
                            Text = a1.label,
                        }
                    ),
                    Padding = if not a1.description then
                        nil
                    else
                        React.createElement(
                            View,
                            {tag = "size-full-200", LayoutOrder = v2()}
                        ),
                    Description = if not a1.description then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                tag = "auto-y size-full-0 text-align-x-left text-wrap text-label-small",
                                LayoutOrder = v2(),
                                textStyle = v1.Color.Extended.White.White_80,
                                Text = a1.description,
                            }
                        ),
                }
            ),
            FieldContainer = React.createElement(
                View,
                {tag = "row align-x-right align-y-center", Size = v3, LayoutOrder = v2()},
                {
                    (React.createElement(
                        View,
                        {
                            tag = "row align-x-center align-y-center auto-xy padding-right-small padding-y-medium",
                        },
                        React.createElement(Field, a1)
                    )),
                }
            ),
        }
    )
end