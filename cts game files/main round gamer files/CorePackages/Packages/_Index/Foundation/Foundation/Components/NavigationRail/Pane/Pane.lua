-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.Pane.Pane
-- Decompile time: 9.85 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local Divider = require(Foundation.Components.Divider)
local Icon = require(Foundation.Components.Icon)
local Orientation = require(Foundation.Enums.Orientation)
local PaneGroup = require(script.Parent.PaneGroup)

require(script.Parent.PaneTypes)

local ScrollView = require(Foundation.Components.ScrollView)
local StableFadeHost = require(script.Parent.Parent.StableFadeHost)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local usePaneVariants = require(script.Parent.usePaneVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local Icon_2 = BuilderIcons.Icon

return React.memo(function(a1)
    -- Line: 38
    -- upvalues: useTokens (val), usePaneVariants (val), React (val), PaneGroup (val), View (val), Divider (val)
    -- upvalues: Orientation (val), StableFadeHost (val), Icon (val), Icon_2 (val), Text (val), ScrollView (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = usePaneVariants(useTokens(), false)
    local pane = a1.pane
    local u355 = React.useRef(pane)
    u355.current = pane
    local v5 = React.useCallback(
        function(a1) -- Line: 48; upvalues: u355 (val)
            if a1.onActivated ~= nil then
                a1.onActivated()
                return
            end

            if u355.current.onActivated ~= nil then
                u355.current.onActivated(a1.id)
            end
        end,
        {}
    )
    local v6 = React.useCallback(
        function(a1, a2) -- Line: 56; upvalues: u355 (val); types: a2: boolean
            u355.current.onExpandedGroupChanged(a1, a2)
        end,
        {}
    )
    local id = nil
    local u53 = false

    if pane.activeItemId ~= nil then
        v1 = nil
        v2 = nil

        for i, j in pane.groups, v1, v2 do
            for k, n in j.items do
                if n.id == pane.activeItemId then
                    id = j.id
                    u53 = j.text ~= nil
                    break
                end
            end

            if id ~= nil then
                break
            end
        end
    end

    local useEffect = React.useEffect
    v2 = {id, u53, pane.activeItemId}

    useEffect(
        function() -- Line: 78; upvalues: id (ref), u53 (ref), u355 (val)
            if id ~= nil and u53 then
                local current = u355.current

                if current.expandedGroups[id] ~= true then
                    current.onExpandedGroupChanged(id, true)
                end
            end
        end,
        v2
    )

    local useMemo = React.useMemo
    v2 = {a1.openProgress}
    local v7 = useMemo(
        function() -- Line: 88; upvalues: a1 (val)
            return a1.openProgress:map(function(a1) -- Line: 89; types: a1: number
                return 1 - a1
            end)
        end,
        v2
    )
    v1 = {}
    local v8 = nil
    local v9 = nil

    for m, i5 in pane.groups, v8, v9 do
        v3 = tostring(i5.id)
        v1[v3] = (React.createElement(
            PaneGroup,
            {
                activeItemId = if i5.id ~= id then nil else pane.activeItemId,
                group = i5,
                hasPaneAction = pane.onActivated ~= nil,
                isExpanded = pane.expandedGroups[i5.id] == true,
                LayoutOrder = m,
                onItemActivated = v5,
                onToggled = v6,
                railTestId = a1.railTestId,
                testId = ("%*--group-%*"):format(a1.testId, i5.id),
            }
        ))
    end

    local createElement = React.createElement
    v9 = {
        Position = a1.Position,
        Size = UDim2.new(0, a1.width, 1, 0),
        testId = a1.testId,
    }
    local isOpen = pane.isOpen or a1.isAnimating
    v9.Visible = isOpen

    return (createElement(
        View,
        v9,
        {
            Separator = React.createElement(
                Divider,
                {
                    orientation = Orientation.Vertical,
                    testId = ("%*--separator"):format(a1.testId),
                    ZIndex = v4.separator.ZIndex,
                }
            ),
            FadingContent = React.createElement(
                StableFadeHost,
                {
                    contentSize = Enum.AutomaticSize.None,
                    isFading = a1.isAnimating,
                    tag = v4.fadingContent.tag,
                    transparency = v7,
                },
                {
                    Content = React.createElement(
                        View,
                        {tag = v4.content.tag},
                        {
                            Header = React.createElement(
                                View,
                                {
                                    LayoutOrder = 1,
                                    tag = v4.header.tag,
                                    testId = ("%*--header"):format(a1.testId),
                                },
                                {
                                    Content = React.createElement(
                                        View,
                                        {tag = v4.headerContent.tag},
                                        {
                                            Back = React.createElement(
                                                View,
                                                {
                                                    onActivated = function() -- Line: 138; upvalues: u355 (val)
                                                        u355.current.onClose()
                                                    end,
                                                    tag = v4.backRow.tag,
                                                    testId = ("%*--back"):format(a1.testId),
                                                },
                                                {Leading = React.createElement(
                                                    View,
                                                    {LayoutOrder = 1, tag = v4.backLeading.tag},
                                                    {Icon = React.createElement(
                                                        Icon,
                                                        {LayoutOrder = 1, name = Icon_2.ChevronLargeLeft}
                                                    )}
                                                ), Text = React.createElement(
                                                    Text,
                                                    {LayoutOrder = 2, tag = v4.backText.tag, testId = ("%*--label"):format(a1.testId), Text = pane.text}
                                                )}
                                            ),
                                        }
                                    ),
                                    HeaderDivider = React.createElement(
                                        View,
                                        {tag = v4.headerDivider.tag},
                                        {
                                            Line = React.createElement(
                                                Divider,
                                                {}
                                            ),
                                        }
                                    ),
                                }
                            ),
                            Body = React.createElement(
                                ScrollView,
                                {
                                    LayoutOrder = 2,
                                    scroll = {
                                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                                        CanvasSize = UDim2.fromScale(1, 0),
                                        ScrollingDirection = Enum.ScrollingDirection.Y,
                                    },
                                    selection = {Selectable = false},
                                    tag = v4.body.tag,
                                    testId = ("%*--body"):format(a1.testId),
                                },
                                {
                                    List = React.createElement(
                                        View,
                                        {tag = v4.list.tag},
                                        v1
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    ))
end)