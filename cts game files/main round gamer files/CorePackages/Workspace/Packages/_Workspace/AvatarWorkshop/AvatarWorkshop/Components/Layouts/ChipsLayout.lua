-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.Layouts.ChipsLayout
-- Decompile time: 7.13 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local ItemSlotsLayoutContext = require(script.Parent.ItemSlotsLayoutContext)
local useSlidingOffset = require(script.Parent.useSlidingOffset)
local u24 = 0

return function(a1)
    -- Line: 27
    -- upvalues: React (val), ItemSlotsLayoutContext (val), useTokens (val), u24 (ref), useSlidingOffset (val)
    -- upvalues: Foundation (val)
    -- types: a1: table
    local activeChipId = a1.activeChipId
    local onChipActivated = a1.onChipActivated
    local v1 = React.useContext(ItemSlotsLayoutContext)
    local v2 = React.useRef(nil)
    local v3 = useTokens()
    local v4, u17 = React.useState(u24)
    local v5 = v4 + v3.Padding.Medium * 2
    local v6 = React.useCallback(
        function(a1) -- Line: 37; upvalues: u24 (upval), u17 (val); types: a1: userdata
            local Y = a1.AbsoluteSize.Y

            if Y == 0 then
                return
            end

            u24 = Y
            u17(Y)
        end,
        {}
    )
    local isRowHidden = v1.isRowHidden

    useSlidingOffset(v2, if not isRowHidden then v1.contentInsetTop else 0, isRowHidden)

    local u41 = v1.contentInsetTop + v5
    local onContentScrolled = v1.onContentScrolled
    local showRow = v1.showRow
    local v7 = {activeChipId, showRow}

    React.useEffect(
        function() -- Line: 53; upvalues: showRow (val)
            showRow()
        end,
        v7
    )

    return React.createElement(
        Foundation.View,
        {tag = "size-full clip"},
        {
            ContentContainer = React.createElement(
                Foundation.View,
                {tag = "size-full padding-x-medium", ZIndex = 1},
                {
                    Provider = React.createElement(
                        ItemSlotsLayoutContext.Provider,
                        {
                            value = React.useMemo(
                                function()
                                    -- Line: 56
                                    -- upvalues: u41 (val), isRowHidden (val), onContentScrolled (val), showRow (val)
                                    return {
                                        contentInsetTop = u41,
                                        isRowHidden = isRowHidden,
                                        onContentScrolled = onContentScrolled,
                                        showRow = showRow,
                                    }
                                end,
                                {u41, isRowHidden, onContentScrolled, showRow}
                            ),
                        },
                        a1.children
                    ),
                }
            ),
            ChipsContainer = React.createElement(
                Foundation.View,
                {
                    tag = "padding-medium bg-surface-100",
                    ZIndex = 2,
                    Size = UDim2.new(1, 0, 0, v5),
                    ref = v2,
                },
                {
                    ChipsMeasure = React.createElement(
                        Foundation.View,
                        {tag = "size-full-0 auto-y", onAbsoluteSizeChanged = v6},
                        {
                            Chips = React.createElement(
                                Foundation.ChipGroup,
                                {
                                    chips = React.useMemo(
                                        function()
                                            -- Line: 65
                                            -- upvalues: a1 (val), activeChipId (val), onChipActivated (val)
                                            local v1
                                            local v2 = {}
                                            local v3 = nil
                                            local v4 = nil

                                            for i, j in a1.chips, v3, v4 do
                                                local id = j.id
                                                v1 = {
                                                    text = j.text,
                                                    isChecked = id == activeChipId,
                                                    onActivated = function()
                                                        -- Line: 72
                                                        -- upvalues: onChipActivated (upval), id (val)
                                                        onChipActivated(id)
                                                    end,
                                                }
                                                v2[i] = v1
                                            end

                                            return v2
                                        end,
                                        {a1.chips, activeChipId, onChipActivated}
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end