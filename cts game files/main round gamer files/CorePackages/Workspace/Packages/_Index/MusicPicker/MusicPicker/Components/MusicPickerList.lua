-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MusicPicker.MusicPicker.Components.MusicPickerList
-- Decompile time: 6.60 ms

local MusicPicker = script:FindFirstAncestor("MusicPicker")
local Parent = MusicPicker.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Button = Foundation.Button
local Icon = Foundation.Icon
local Radius = Foundation.Enums.Radius
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local ScrollView = Foundation.ScrollView
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local MusicPickerRow = require(MusicPicker.Components.MusicPickerRow)

require(MusicPicker.Types.MusicPickerTypes)

return function(a1)
    -- Line: 40
    -- upvalues: useTokens (val), React (val), View (val), Icon (val), Text (val), Skeleton (val), Radius (val)
    -- upvalues: Button (val), Foundation (val), MusicPickerRow (val), ScrollView (val), ScrollBarVisibility (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local content = a1.content
    local emptyState = content.emptyState
    local onLoadMore = content.onLoadMore
    local u8 = content.isLoadingMore == true
    local u12 = React.useRef(nil)
    local v3 = {onLoadMore, u8}
    local u21 = React.useCallback(
        function(a1) -- Line: 48; upvalues: onLoadMore (val), u8 (val); types: a1: userdata
            if onLoadMore ~= nil and not u8 then
                local Y = a1.AbsoluteCanvasSize.Y
                local Y_2 = a1.AbsoluteWindowSize.Y

                if not (Y <= 0) and not (Y_2 <= 0) then
                    local v1 = a1.CanvasPosition.Y + Y_2

                    if Y - 128 <= v1 then
                        onLoadMore()
                    end
                end
            end
        end,
        v3
    )
    local useEffect = React.useEffect
    local v4 = {u21, #content.items}

    useEffect(
        function() -- Line: 67; upvalues: u12 (val), u21 (val)
            local current = u12.current

            if current ~= nil then
                u21(current)
            end
        end,
        v4
    )

    if content.status == "success" and #content.items == 0 and emptyState ~= nil then
        return React.createElement(
            View,
            {
                testId = "saved-empty-state",
                tag = "col align-x-center align-y-center gap-xxlarge size-full padding-bottom-xxlarge",
                LayoutOrder = a1.LayoutOrder,
                flexItem = {FlexMode = Enum.UIFlexMode.Shrink},
            },
            {
                Graphic = React.createElement(
                    View,
                    {LayoutOrder = 1, tag = "size-3000"},
                    {
                        Tile = React.createElement(
                            View,
                            {
                                Rotation = -15,
                                testId = "saved-empty-state-tile",
                                tag = "position-center-center anchor-center-center size-2400 stroke-thick stroke-muted radius-medium",
                            }
                        ),
                        Icon = React.createElement(
                            Icon,
                            {
                                testId = "saved-empty-state-icon",
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                                name = emptyState.icon,
                                size = v2.Size.Size_1200,
                                style = v2.Color.Content.Emphasis,
                            }
                        ),
                    }
                ),
                Copy = React.createElement(
                    View,
                    {LayoutOrder = 2, tag = "col align-x-center gap-small size-full-0 auto-y"},
                    {
                        Title = React.createElement(
                            Text,
                            {
                                LayoutOrder = 1,
                                tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-center content-emphasis",
                                Text = emptyState.title,
                            }
                        ),
                        Subtitle = React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default",
                                Text = emptyState.subtitle,
                            }
                        ),
                    }
                ),
            }
        )
    end

    if content.status == "loading" then
        local v5
        v3 = {}

        for m = 1, 6 do
            v5 = ("Skeleton%*"):format(m)
            v3[v5] = (React.createElement(
                Skeleton,
                {
                    LayoutOrder = m,
                    radius = Radius.Medium,
                    Size = UDim2.new(1, 0, 0, 64),
                }
            ))
        end

        v1 = v3
    elseif content.status == "error" then
        v1 = {
            Error = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y padding-top-large text-body-medium text-align-x-center content-default",
                    Text = content.errorText or "",
                }
            ),
            Retry = if content.onRetry == nil then
                nil
            else
                React.createElement(
                    Button,
                    {
                        LayoutOrder = 2,
                        onActivated = content.onRetry,
                        size = Foundation.Enums.InputSize.Small,
                        text = content.retryText or "",
                        variant = Foundation.Enums.ButtonVariant.Standard,
                    }
                ),
        }
    else
        local v6

        if content.status ~= "success" then
            v3 = #content.items

            if not (v3 > 0) then
                v1 = nil
            else
                v3 = {}

                for i, j in content.items do
                    v6 = tostring(j.id)
                    v3[v6] = (React.createElement(
                        MusicPickerRow,
                        {item = j, layoutOrder = i, onSelect = a1.onSelect}
                    ))
                end

                if u8 then
                    v3.LoadingMore = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = #content.items + 1,
                            radius = Radius.Medium,
                            Size = UDim2.new(1, 0, 0, 64),
                        }
                    )
                    v3.LoadingMoreSpacer = React.createElement(
                        View,
                        {
                            LayoutOrder = #content.items + 2,
                            Size = UDim2.new(1, 0, 0, v2.Padding.Large),
                        }
                    )
                end

                v1 = v3
            end
        elseif #content.items ~= 0 then
            v3 = #content.items

            if not (v3 > 0) then
                v1 = nil
            else
                v3 = {}

                for k, n in content.items do
                    v6 = tostring(n.id)
                    v3[v6] = (React.createElement(
                        MusicPickerRow,
                        {item = n, layoutOrder = k, onSelect = a1.onSelect}
                    ))
                end

                if u8 then
                    v3.LoadingMore = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = #content.items + 1,
                            radius = Radius.Medium,
                            Size = UDim2.new(1, 0, 0, 64),
                        }
                    )
                    v3.LoadingMoreSpacer = React.createElement(
                        View,
                        {
                            LayoutOrder = #content.items + 2,
                            Size = UDim2.new(1, 0, 0, v2.Padding.Large),
                        }
                    )
                end

                v1 = v3
            end
        else
            v1 = {
                Empty = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y padding-top-large text-body-medium text-align-x-center content-default",
                        Text = content.emptyText or "",
                    }
                ),
            }
        end
    end

    return React.createElement(
        ScrollView,
        {
            tag = "col align-x-left align-y-top size-full",
            LayoutOrder = a1.LayoutOrder,
            flexItem = {FlexMode = Enum.UIFlexMode.Shrink},
            layout = {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                Padding = UDim.new(0, if content.status ~= "loading" then v2.Gap.XXSmall else v2.Gap.Small),
                SortOrder = Enum.SortOrder.LayoutOrder,
            },
            scroll = {
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = if onLoadMore == nil then nil else UDim2.new(),
                ScrollingDirection = Enum.ScrollingDirection.Y,
                scrollBarVisibility = ScrollBarVisibility.None,
            },
            scrollingFrameRef = u12,
            onCanvasPositionChanged = if onLoadMore == nil then nil else u21,
            onAbsoluteCanvasSizeChanged = if onLoadMore == nil then nil else u21,
            onAbsoluteWindowSizeChanged = if onLoadMore == nil then nil else u21,
        },
        v1
    )
end