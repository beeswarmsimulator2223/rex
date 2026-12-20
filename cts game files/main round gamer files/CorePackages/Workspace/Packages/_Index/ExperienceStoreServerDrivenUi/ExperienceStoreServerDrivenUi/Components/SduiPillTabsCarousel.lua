-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Components.SduiPillTabsCarousel
-- Decompile time: 5.83 ms

local Parent = script:FindFirstAncestor("ExperienceStoreServerDrivenUi").Parent
local React = require(Parent.React)
local FFlagSduiLocalFeedFilter = require(Parent.SharedFlags).FFlagSduiLocalFeedFilter
local Foundation = require(Parent.Foundation)
local Chip = Foundation.Chip
local ScrollView = Foundation.ScrollView
local View = Foundation.View
local ChipSize = Foundation.Enums.ChipSize
local Visibility = Foundation.Enums.Visibility
local u23 = {
    AutomaticCanvasSize = Enum.AutomaticSize.X,
    AutomaticSize = Enum.AutomaticSize.Y,
}
u23.CanvasSize = UDim2.fromScale(0, 0)
u23.ScrollingDirection = Enum.ScrollingDirection.X
u23.scrollBarVisibility = Visibility.None
local u32 = {Selectable = false}
local u36 = React.memo(function(a1) -- Line: 78; upvalues: React (val), Chip (val); types: a1: table
    local optionId = a1.optionId
    local onSelect = a1.onSelect

    return React.createElement(
        Chip,
        {
            text = a1.displayName,
            isChecked = a1.isChecked,
            size = a1.chipSize,
            LayoutOrder = a1.layoutOrder,
            onActivated = React.useCallback(
                function() -- Line: 82; upvalues: onSelect (val), optionId (val)
                    onSelect(optionId)
                end,
                {onSelect, optionId}
            ),
        }
    )
end)

return React.memo(function(a1)
    -- Line: 97
    -- upvalues: ChipSize (val), FFlagSduiLocalFeedFilter (val), React (val), u36 (val), ScrollView (val), u23 (val)
    -- upvalues: u32 (val), View (val)
    -- types: a1: table
    local options = a1.options
    local onOptionActivated = a1.onOptionActivated
    local chipSize = a1.chipSize

    if not chipSize then
        chipSize = ChipSize.Medium
    end

    local selectedOption = a1.selectedOption

    if not FFlagSduiLocalFeedFilter then
        if selectedOption == nil or selectedOption == "" then
            selectedOption = "all"
        end
    elseif selectedOption == nil or selectedOption == "" then
        selectedOption = a1.defaultOption
    end

    local u19 = React.useRef(onOptionActivated)
    local v1 = {onOptionActivated}

    React.useEffect(
        function() -- Line: 112; upvalues: u19 (val), onOptionActivated (val)
            u19.current = onOptionActivated
        end,
        v1
    )

    local useEffect_2 = React.useEffect
    v1 = {a1.defaultOption, a1.selectedOption}

    useEffect_2(
        function() -- Line: 116; upvalues: a1 (val), FFlagSduiLocalFeedFilter (upval), u19 (val)
            local defaultOption = a1.defaultOption

            if FFlagSduiLocalFeedFilter then
                local current

                if a1.selectedOption == nil then
                    if defaultOption ~= nil and defaultOption ~= "" then
                        current = u19.current

                        if current then
                            current(
                                nil,
                                nil,
                                {selectedCategoryId = defaultOption}
                            )
                        end
                    end
                elseif a1.selectedOption == "" and defaultOption ~= nil and defaultOption ~= "" then
                    current = u19.current

                    if current then
                        current(
                            nil,
                            nil,
                            {selectedCategoryId = defaultOption}
                        )
                    end
                end
            end
        end,
        v1
    )

    local u39 = React.useCallback(
        function(a1) -- Line: 131; upvalues: u19 (val); types: a1: string
            local current = u19.current

            if current then
                current(
                    nil,
                    nil,
                    {selectedCategoryId = a1}
                )
            end
        end,
        {}
    )
    local v2 = {options, selectedOption, u39, chipSize}
    local v3 = React.useMemo(
        function()
            -- Line: 138
            -- upvalues: options (val), React (upval), u36 (upval), selectedOption (ref), chipSize (val), u39 (val)
            local createElement, optionId, v1, v2
            local v3 = {}

            if not options then
                return v3
            end

            local v4 = nil
            local v5 = nil

            for i, j in options, v4, v5 do
                optionId = j.optionId
                v2 = "Pill_" .. optionId
                createElement = React.createElement
                v1 = {
                    optionId = optionId,
                    displayName = j.displayName,
                    isChecked = optionId == selectedOption,
                    chipSize = chipSize,
                    layoutOrder = i,
                    onSelect = u39,
                }
                v3[v2] = (createElement(u36, v1))
            end

            return v3
        end,
        v2
    )
    local useMemo_2 = React.useMemo
    local v4 = {a1.tag}
    v1 = useMemo_2(
        function() -- Line: 157; upvalues: a1 (val)
            local v1 = {["size-full-0 auto-y"] = true}

            if a1.tag then
                v1[a1.tag] = true
            end

            return v1
        end,
        v4
    )

    if options and #options ~= 0 then
        return (React.createElement(
            ScrollView,
            {LayoutOrder = a1.layoutOrder, tag = v1, scroll = u23, selection = u32},
            {
                Row = React.createElement(
                    View,
                    {tag = "row gap-small auto-xy"},
                    v3
                ),
            }
        ))
    end

    return nil
end)