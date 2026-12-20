-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.Pane.PaneGroup
-- Decompile time: 7.97 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local Icon = require(Foundation.Components.Icon)
local PaneItem = require(script.Parent.PaneItem)

require(script.Parent.PaneTypes)

local Text = require(Foundation.Components.Text)
require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useEasedProgress = require(script.Parent.useEasedProgress)
local usePaneVariants = require(script.Parent.usePaneVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local Icon_2 = BuilderIcons.Icon

return React.memo(function(a1)
    -- Line: 38
    -- upvalues: useTokens (val), usePaneVariants (val), useEasedProgress (val), React (val), PaneItem (val), View (val)
    -- upvalues: Text (val), Icon (val), Icon_2 (val)
    -- types: a1: table
    local createElement_7, depth, testId_6, v1, v2, v3
    local v4 = useTokens()
    local group = a1.group
    local v5 = usePaneVariants(v4, group.text ~= nil)
    local isExpanded = a1.isExpanded or not v3
    local u22, v6 = useEasedProgress(if not isExpanded then 0 else 1)
    local u27, u309 = React.useBinding(0)
    local u32, u33 = React.useBinding(1)
    local Size_1000 = v4.Size.Size_1000
    local v7 = {Size_1000}
    local v8 = React.useCallback(
        function(a1) -- Line: 51; upvalues: u33 (val), Size_1000 (val); types: a1: userdata
            local Y = a1.AbsoluteSize.Y

            if Y > 0 then
                u33(Y / Size_1000)
            end
        end,
        v7
    )
    local v9 = {u27, u22, u32}
    local v10 = React.useMemo(
        function() -- Line: 58; upvalues: React (upval), u27 (val), u22 (val), u32 (val)
            return React.joinBindings({height = u27, progress = u22, scale = u32}):map(function(a1)
                -- Line: 60
                -- types: a1: table
                return UDim2.new(1, 0, 0, a1.height / (if not (0 < a1.scale) then 1 else a1.scale) * a1.progress)
            end)
        end,
        v9
    )
    local v11 = {u22}
    v7 = React.useMemo(
        function() -- Line: 66; upvalues: u22 (val)
            return u22:map(function(a1) -- Line: 67; types: a1: number
                return a1 * -180
            end)
        end,
        v11
    )
    v9 = {}
    local v12 = nil
    local v13 = nil

    for i, j in group.items, v12, v13 do
        v1 = tostring(j.id)
        createElement_7 = React.createElement
        v2 = {}
        depth = j.depth or (if not v3 then 0 else 1)
        v2.depth = depth
        v2.isActive = j.id == a1.activeItemId
        v2.item = j
        v2.LayoutOrder = i
        v2.onActivated = if j.onActivated ~= nil then
            a1.onItemActivated
        else
            if not a1.hasPaneAction then nil else a1.onItemActivated
        testId_6 = j.testId or ("%*--pane-item-%*"):format(a1.railTestId, j.id)
        v2.testId = testId_6
        v9[v1] = (createElement_7(PaneItem, v2))
    end

    return React.createElement(
        View,
        {LayoutOrder = a1.LayoutOrder, tag = v5.group.tag, testId = a1.testId},
        {
            Header = if not v3 then
                nil
            else
                React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        onActivated = function() -- Line: 92; upvalues: a1 (val), group (val)
                            a1.onToggled(group.id, not a1.isExpanded)
                        end,
                        onAbsoluteSizeChanged = v8,
                        tag = v5.groupHeader.tag,
                        testId = ("%*--header"):format(a1.testId),
                    },
                    {
                        Text = React.createElement(
                            Text,
                            {
                                LayoutOrder = 1,
                                tag = v5.groupHeaderText.tag,
                                testId = ("%*--text"):format(a1.testId),
                                Text = group.text,
                            }
                        ),
                        Chevron = React.createElement(
                            Icon,
                            {
                                LayoutOrder = 2,
                                name = Icon_2.ChevronLargeDown,
                                Rotation = v7,
                                testId = ("%*--chevron"):format(a1.testId),
                            }
                        ),
                    }
                ),
            Items = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    Size = if not v3 then nil else v10,
                    tag = v5.groupItems.tag,
                    testId = ("%*--items"):format(a1.testId),
                    Visible = isExpanded or v6,
                },
                {
                    Rows = React.createElement(
                        View,
                        {
                            onAbsoluteSizeChanged = if not v3 then
                                nil
                            else
                                function(a1) -- Line: 123; upvalues: u309 (val); types: a1: userdata
                                    u309(a1.AbsoluteSize.Y)
                                end,
                            tag = v5.groupRows.tag,
                            testId = ("%*--rows"):format(a1.testId),
                        },
                        v9
                    ),
                }
            ),
        }
    )
end)