-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Time.TimeList
-- Decompile time: 8.40 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local DateTimeCalendarViewUtilities = require(script.Parent.Parent.Utilities.DateTimeCalendarViewUtilities)
local DateTimeLayoutUtilities = require(script.Parent.Parent.Utilities.DateTimeLayoutUtilities)
local DateTimeUtilities = require(script.Parent.Parent.DateTimeUtilities)
local ScrollView = require(Foundation.Components.ScrollView)
local StateLayerMode = require(Foundation.Enums.StateLayerMode)
local Text = require(Foundation.Components.Text)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)
local u50 = {testId = "--foundation-time-list"}

return function(a1)
    -- Line: 34
    -- upvalues: withDefaults (val), u50 (val), useTokens (val), DateTimeLayoutUtilities (val), React (val)
    -- upvalues: DateTimeCalendarViewUtilities (val), DateTimeUtilities (val), Text (val), StateLayerMode (val)
    -- upvalues: ScrollView (val)
    -- types: a1: table
    local Inverse, createElement_2, v1, v2, v3, v4
    local u160 = withDefaults(a1, u50)
    local v5 = useTokens()
    local Size_900 = v5.Size.Size_900
    local width = u160.width or UDim.new(0, DateTimeLayoutUtilities.TIME_LIST_WIDTH)
    local u203 = React.useRef(nil)
    local u22 = React.useRef(false)
    local u26 = React.useRef(true)
    local u30 = React.useRef(nil)
    local useMemo = React.useMemo
    local v6 = {u160.dateTime, u160.dayAnchor}
    local u38, v7 = useMemo(
        function() -- Line: 45; upvalues: u160 (val), DateTimeCalendarViewUtilities (upval)
            return DateTimeCalendarViewUtilities.getTimeSlotsForDay(u160.dateTime or u160.dayAnchor or DateTime.now())
        end,
        v6
    )
    local u207 = if not u160.dateTime then nil else v7

    local function getTimeKey(a1) -- Line: 52; upvalues: DateTimeUtilities (upval); types: a1: number?
        if a1 == nil then
            return nil
        end

        local v1 = DateTimeUtilities.toLocalTime(DateTime.fromUnixTimestamp(a1))

        return string.format("%02d:%02d", v1.Hour, v1.Minute)
    end

    local useEffect = React.useEffect
    local v8 = {u207, u38, Size_900, u160.height}

    useEffect(
        function()
            -- Line: 63
            -- upvalues: u207 (val), DateTimeUtilities (upval), u22 (val), u30 (val), u26 (val), u203 (val)
            -- upvalues: DateTimeCalendarViewUtilities (upval), u38 (val), Size_900 (val), u160 (val)
            local v1

            if u207 ~= nil then
                local v2 = DateTimeUtilities.toLocalTime(DateTime.fromUnixTimestamp(u207))
                v1 = string.format("%02d:%02d", v2.Hour, v2.Minute)
            else
                v1 = nil
            end

            if u22.current then
                u22.current = false
                u30.current = v1
                u26.current = false

                return
            end

            local current = u203.current

            if not current then
                return
            end

            local current_2 = u26.current
            u26.current = false

            if v1 == nil then
                u30.current = nil
                return
            end

            if v1 == u30.current then
                return
            end

            if not current_2 and u30.current == nil then
                u30.current = v1
                return
            end

            u30.current = v1
            local v3 = DateTimeCalendarViewUtilities.getTimeSlotIndex(u38, u207)

            if not v3 then
                return
            end

            current.CanvasPosition = Vector2.new(0, (math.max(0, (v3 - 1) * Size_900 - u160.height / 2 + Size_900 / 2)))
        end,
        v8
    )

    local v9 = {}
    v8 = nil
    local v10 = nil

    for i, j in u38, v8, v10 do
        v1 = j.id == u207
        v2 = ("slot-%*"):format(j.id)
        createElement_2 = React.createElement
        v3 = {
            tag = "size-full-0 auto-y padding-x-medium text-body-medium text-align-x-left text-align-y-center radius-medium",
            LayoutOrder = i,
            Size = UDim2.new(1, 0, 0, Size_900),
            Text = j.text,
            textStyle = if not v1 then nil else v5.Inverse.Content.Emphasis,
            backgroundStyle = if not v1 then nil else v5.Color.System.Contrast,
        }
        v4 = {}
        Inverse = if not v1 then StateLayerMode.Default else StateLayerMode.Inverse
        v4.mode = Inverse
        v3.stateLayer = v4

        function v3.onActivated() -- Line: 120; upvalues: u22 (val), u160 (val), j (val)
            u22.current = true
            u160.onItemChanged(j.id)
        end

        v3.testId = ("%*--slot-%*"):format(u160.testId, i)
        v9[v2] = (createElement_2(Text, v3))
    end

    return React.createElement(
        ScrollView,
        {
            LayoutOrder = u160.LayoutOrder,
            Size = UDim2.new(width.Scale, width.Offset, 0, u160.height),
            layout = {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
            },
            scroll = {
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.fromOffset(0, 0),
                ScrollingDirection = Enum.ScrollingDirection.Y,
            },
            scrollingFrameRef = u203,
            testId = u160.testId,
        },
        v9
    )
end