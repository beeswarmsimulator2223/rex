-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SubagentStatus.SubagentStatus
-- Decompile time: 7.23 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function hasChildren(a1) -- Line: 24
    if a1 == nil then
        return false
    end

    if typeof(a1) ~= "table" then
        return true
    end

    for i, j in a1 do
        if j ~= nil then
            return true
        end
    end

    return false
end

return React.memo(function(a1)
    -- Line: 39
    -- upvalues: useTokens (val), React (val), View (val), Text (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = a1.testId or "subagent-status"
    local v4 = a1.isDisabled == true
    local children = a1.children

    if children == nil then
        v1 = false
    elseif typeof(children) == "table" then
        for i, j in children do
            if j ~= nil then
                return React.createElement(
                    View,
                    {
                        tag = "row align-x-center align-y-center size-0-800 auto-x radius-circle clip",
                        LayoutOrder = a1.layoutOrder,
                        backgroundStyle = v2.Color.ActionStandard.Background,
                        cursor = {
                            radius = UDim.new(0, v2.Radius.Circle),
                            offset = v2.Size.Size_200,
                            borderWidth = math.floor(v2.Stroke.Thicker),
                        },
                        GroupTransparency = if not v4 then 0 else 0.5,
                        isDisabled = v4,
                        onActivated = a1.onActivated,
                        selection = {Selectable = not v4},
                        testId = v3,
                    },
                    {
                        Text = React.createElement(
                            Text,
                            {
                                LayoutOrder = 1,
                                tag = "shrink size-0-full auto-x text-label-medium text-truncate-end",
                                Text = a1.text,
                                padding = {
                                    left = UDim.new(0, v2.Padding.Medium),
                                    right = nil,
                                },
                                textStyle = v2.Color.ActionStandard.Foreground,
                                testId = ("%*-text"):format(v3),
                            }
                        ),
                        Trailing = if not v1 then
                            nil
                        else
                            React.createElement(
                                View,
                                {
                                    LayoutOrder = 2,
                                    tag = "row align-x-center align-y-center auto-xy padding-left-small padding-right-medium",
                                    testId = ("%*-trailing"):format(v3),
                                },
                                a1.children
                            ),
                    }
                )
            end
        end

        v1 = false
    else
        v1 = true
    end

    return React.createElement(
        View,
        {
            tag = "row align-x-center align-y-center size-0-800 auto-x radius-circle clip",
            LayoutOrder = a1.layoutOrder,
            backgroundStyle = v2.Color.ActionStandard.Background,
            cursor = {
                radius = UDim.new(0, v2.Radius.Circle),
                offset = v2.Size.Size_200,
                borderWidth = math.floor(v2.Stroke.Thicker),
            },
            GroupTransparency = if not v4 then 0 else 0.5,
            isDisabled = v4,
            onActivated = a1.onActivated,
            selection = {Selectable = not v4},
            testId = v3,
        },
        {
            Text = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "shrink size-0-full auto-x text-label-medium text-truncate-end",
                    Text = a1.text,
                    padding = {
                        left = UDim.new(0, v2.Padding.Medium),
                        right = if not v1 then UDim.new(0, v2.Padding.Medium) else nil,
                    },
                    textStyle = v2.Color.ActionStandard.Foreground,
                    testId = ("%*-text"):format(v3),
                }
            ),
            Trailing = if not v1 then
                nil
            else
                React.createElement(
                    View,
                    {
                        LayoutOrder = 2,
                        tag = "row align-x-center align-y-center auto-xy padding-left-small padding-right-medium",
                        testId = ("%*-trailing"):format(v3),
                    },
                    a1.children
                ),
        }
    )
end)