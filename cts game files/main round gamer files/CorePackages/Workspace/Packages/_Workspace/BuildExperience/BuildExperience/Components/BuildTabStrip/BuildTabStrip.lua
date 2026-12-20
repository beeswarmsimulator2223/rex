-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildTabStrip.BuildTabStrip
-- Decompile time: 5.81 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FFlagBuildExperienceUnreadService = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)
local StatusIndicator = Foundation.StatusIndicator
local Text = Foundation.Text
local View = Foundation.View
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 29
    -- upvalues: useTokens (val), React (val), Text (val), FFlagBuildExperienceUnreadService (val), View (val)
    -- upvalues: StatusIndicator (val), StatusIndicatorVariant (val)
    -- types: a1: table
    local v1, v2
    local v3 = useTokens()
    local v4 = a1.testId or "BuildTabStrip"
    local onActivated = a1.onActivated
    local u219 = #a1.tabs
    local v5 = nil
    local v6 = {}
    local v7 = nil
    local v8 = nil
    local v9 = a1

    for i, j in a1.tabs, v7, v8 do
        if j.id == v9.activeTabId then
            v5 = i - 1
        end

        local id = j.id
        v1 = React.createElement(
            Text,
            {
                tag = "position-center-center anchor-center-center auto-xy text-label-medium content-emphasis",
                Text = j.text,
            }
        )

        if FFlagBuildExperienceUnreadService and j.indicator ~= nil then
            v1 = React.createElement(
                View,
                {
                    tag = "row align-y-center gap-small position-center-center anchor-center-center auto-xy",
                },
                {
                    Text = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "auto-xy text-label-medium content-emphasis",
                            Text = j.text,
                        }
                    ),
                    AttentionDot = React.createElement(
                        StatusIndicator,
                        {
                            LayoutOrder = 2,
                            variant = StatusIndicatorVariant.Emphasis,
                            testId = ("%*.Tab.%*.AttentionDot"):format(v4, id),
                        }
                    ),
                }
            )
        end

        v2 = tostring(id)
        v6[v2] = (React.createElement(
            View,
            {
                tag = "fill size-0-1000 auto-y",
                LayoutOrder = i,
                selection = {Selectable = j.isDisabled ~= true},
                isDisabled = j.isDisabled,
                onActivated = function() -- Line: 70; upvalues: onActivated (val), id (val)
                    if onActivated ~= nil then
                        onActivated(id)
                    end
                end,
                testId = ("%*.Tab.%*"):format(v4, id),
            },
            {
                Text = React.createElement(
                    View,
                    {tag = "size-full-full padding-x-medium padding-y-small"},
                    {Label = v1}
                ),
            }
        ))
    end

    local createElement = React.createElement
    v8 = {tag = "size-full-0 auto-y", LayoutOrder = v9.LayoutOrder, testId = v4}
    local v10 = {
        Divider = React.createElement(
            View,
            {
                tag = "position-bottom-left anchor-bottom-left",
                Size = UDim2.new(1, 0, 0, v3.Stroke.Thick),
                backgroundStyle = v3.Color.Stroke.Default,
                testId = ("%*.Divider"):format(v4),
            }
        ),
        Tabs = React.createElement(
            View,
            {ZIndex = 2, tag = "row size-full-0 auto-y"},
            v6
        ),
    }
    local createElement_3 = React.createElement
    v1 = {ZIndex = 3, tag = "anchor-bottom-left bg-system-contrast"}
    v2 = false

    if v5 ~= nil then
        v2 = u219 > 0
    end

    v1.Visible = v2
    v1.Size = UDim2.new(1 / math.max(u219, 1), 0, 0, v3.Stroke.Thick)
    v2 = if not v9.activeOffset then
        UDim2.fromScale((v5 or 0) / math.max(u219, 1), 1)
    else
        v9.activeOffset:map(function(a1) -- Line: 106; upvalues: u219 (val); types: a1: number
            return UDim2.fromScale(a1 / math.max(u219, 1), 1)
        end)
    v1.Position = v2
    v1.testId = ("%*.Underline"):format(v4)
    v10.Underline = createElement_3(View, v1)

    return createElement(View, v8, v10)
end