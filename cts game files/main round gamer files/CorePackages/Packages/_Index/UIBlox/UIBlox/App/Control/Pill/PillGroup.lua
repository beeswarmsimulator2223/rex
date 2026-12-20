-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Control.Pill.PillGroup
-- Decompile time: 8.87 ms

local Parent_5 = script.Parent
local Parent = Parent_5.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Parent_4 = Parent_3.Parent
local Cryo = require(Parent_4.Cryo)
local React = require(Parent_4.React)
local RoactGamepad = require(Parent_4.RoactGamepad)
local Focusable = RoactGamepad.Focusable
local FitFrame = require(Parent_4.FitFrame)
local FitFrameHorizontal = FitFrame.FitFrameHorizontal
local IconSize = require(Parent_2.ImageSet.Enum.IconSize)
local Images = require(Parent_2.ImageSet.Images)
local useStyle = require(Parent_3.Core.Style.useStyle)
local IconButton = require(Parent_3.App.Button.IconButton)
local useIsGamepad = require(Parent_3.Utility.useIsGamepad)
local ScrollingListWithArrowsAndGradient = require(Parent.HorizontalNav.ScrollingListWithArrowsAndGradient)
local Pillv2 = require(Parent_5.Pillv2)

local function PillGroup(a1)
    -- Line: 60
    -- upvalues: useIsGamepad (val), React (val), useStyle (val), RoactGamepad (val), Cryo (val), IconButton (val)
    -- upvalues: IconSize (val), Images (val), Focusable (val), Pillv2 (val), FitFrameHorizontal (val), FitFrame (val)
    -- upvalues: ScrollingListWithArrowsAndGradient (val)
    -- types: a1: table
    local createElement_5, isLoading_2, onActivated, v1, v2, v3, v4
    local isRoactGamepadEnabled = if a1.isRoactGamepadEnabled == nil then
        true
    else
        a1.isRoactGamepadEnabled
    local v5 = useIsGamepad() and isRoactGamepadEnabled
    local u361 = React.useRef(nil)

    local function scrollToStart() -- Line: 66; upvalues: u361 (val)
        local current = u361.current

        if current then
            current:ScrollToTop()
        end
    end

    local u376 = a1.leftPadding or 15
    local u391 = a1.rightPadding or 15
    local selectedPills = a1.selectedPills

    if not selectedPills then
        selectedPills = {}
    end

    local Theme = useStyle().Theme
    local u431 = React.useCallback(function(a1) -- Line: 81; upvalues: u361 (val)
        if u361.current then
            u361.current.CanvasSize = UDim2.new(0, a1.AbsoluteSize.X, 1, 0)
        end
    end)
    local v6 = React.useRef({})
    local current = isRoactGamepadEnabled and RoactGamepad.useRefCache() or v6.current
    local v7 = React.useCallback(function() -- Line: 90; upvalues: a1 (val)
        if a1.onSelectionChanged then
            a1.onSelectionChanged({})
        end
    end)
    local useMemo = React.useMemo
    local v8 = {a1.pills, selectedPills}
    local v9 = useMemo(
        function() -- Line: 96; upvalues: a1 (val), Cryo (upval), selectedPills (val)
            local v1 = {}

            for i, j in a1.pills do
                if not Cryo.List.find(selectedPills, j) then
                    table.insert(v1, j)
                end
            end

            return Cryo.List.join(selectedPills, v1)
        end,
        v8
    )
    local v10 = #selectedPills > 1
    local u317 = {}
    local v11 = v10
        and React.createElement(
            IconButton,
            {
                layoutOrder = 1,
                key = "0",
                size = UDim2.fromOffset(24, 24),
                iconSize = IconSize.Medium,
                icon = Images["icons/actions/reject"],
                onActivated = v7,
                buttonRef = current[0],
                NextSelectionRight = current[1],
            }
        )
        or nil
    u317.ClearButton = v11
    local isLoading = a1.isLoading
    local v12 = nil
    local v13 = nil

    for i, j in v9, v12, v13 do
        function onActivated()
            -- Line: 124
            -- upvalues: Cryo (upval), selectedPills (val), j (val), u361 (val), a1 (val)
            local v1
            local v2 = if not (Cryo.List.find(selectedPills, j) ~= nil) then
                Cryo.List.join(
                    selectedPills,
                    {j}
                )
            else
                Cryo.List.removeValue(selectedPills, j)

            if not v1 then
                local current = u361.current

                if current then
                    current:ScrollToTop()
                end
            end

            if a1.onSelectionChanged then
                a1.onSelectionChanged(v2)
            end
        end

        if i <= #selectedPills then
            isLoading = false
        end

        if not isRoactGamepadEnabled then
            v2 = current[i] or React.createRef()
            current[i] = v2
        end

        createElement_5 = React.createElement
        v3 = if not isRoactGamepadEnabled then Pillv2 else Focusable[Pillv2]
        v4 = {layoutOrder = i + 1, key = tostring(i), text = j, isSelected = v1}
        isLoading_2 = a1.isLoading and not v1
        v4.isLoading = isLoading_2
        v4.onActivated = onActivated
        v4.ref = current[i]
        v4.NextSelectionLeft = if i > 1 then
            current[i - 1]
        else
            if not v10 then nil else current[i - 1]
        v4.NextSelectionRight = if not (i < #v9) then nil else current[i + 1]
        u317[i] = (createElement_5(v3, v4))
    end

    if isLoading and v5 and isRoactGamepadEnabled then
        u317[1] = (React.createElement(
            Focusable[Pillv2],
            {layoutOrder = 2, key = "1", text = "", ref = current[1]}
        ))
    end

    local function getScrollingListChildren()
        -- Line: 176
        -- upvalues: React (upval), FitFrameHorizontal (upval), FitFrame (upval), u391 (val), u376 (val), u431 (val)
        -- upvalues: u317 (val)
        return {
            SubNavFrame = React.createElement(
                FitFrameHorizontal,
                {
                    height = UDim.new(1, 0),
                    contentPadding = UDim.new(0, 8),
                    margin = FitFrame.Rect.quad(0, u391, 0, u376),
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    BackgroundTransparency = 1,
                    [React.Change.AbsoluteSize] = u431,
                },
                u317
            ),
        }
    end

    v12 = {}
    v13 = #v9

    for k = 1, v13 do
        v12[k] = current[k]
    end

    return React.createElement(
        if not isRoactGamepadEnabled then "Frame" else Focusable.Frame,
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 52),
            BackgroundColor3 = Theme.BackgroundDefault.Color,
            BackgroundTransparency = Theme.BackgroundDefault.Transparency,
            LayoutOrder = a1.layoutOrder,
            ref = a1.forwardRef,
            NextSelectionUp = a1.NextSelectionUp,
            NextSelectionDown = a1.NextSelectionDown,
            defaultChild = if not isRoactGamepadEnabled then nil else current[1],
        },
        {
            ScrollingList = React.createElement(
                ScrollingListWithArrowsAndGradient,
                {
                    listHeight = 52,
                    buttonPadding = 8,
                    padOutsideEdges = false,
                    hideGradient = true,
                    getScollingListContent = getScrollingListChildren,
                    scrollingFrameRef = u361,
                    buttonRefs = v12,
                }
            ),
        }
    )
end

return React.forwardRef(function(a1, a2) -- Line: 221; upvalues: React (val), PillGroup (val), Cryo (val)
    return React.createElement(
        PillGroup,
        Cryo.Dictionary.join(
            a1,
            {forwardRef = a2}
        )
    )
end)