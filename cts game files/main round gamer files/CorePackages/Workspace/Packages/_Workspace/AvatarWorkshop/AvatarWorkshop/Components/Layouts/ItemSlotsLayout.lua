-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.Layouts.ItemSlotsLayout
-- Decompile time: 10.79 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Visibility = Foundation.Enums.Visibility
local ItemSlotCard = require(AvatarWorkshop.Components.ItemSlots.ItemSlotCard)
local getSlotsHiddenOnScroll = require(AvatarWorkshop.Utils.getSlotsHiddenOnScroll)
local ItemSlotsLayoutContext = require(script.Parent.ItemSlotsLayoutContext)
local useSlidingOffset = require(script.Parent.useSlidingOffset)
local u35 = 0

return function(a1)
    -- Line: 39
    -- upvalues: useTokens (val), React (val), u35 (ref), getSlotsHiddenOnScroll (val), useSlidingOffset (val)
    -- upvalues: ItemSlotCard (val), Foundation (val), ItemSlotsLayoutContext (val), Visibility (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = React.useRef(nil)
    local u10, u11 = React.useState(u35)
    local u15, u16 = React.useState(false)
    local u22 = React.useRef(getSlotsHiddenOnScroll.getInitialState())
    local v4 = React.useCallback(
        function(a1) -- Line: 47; upvalues: u35 (upval), u11 (val); types: a1: userdata
            local Y = a1.AbsoluteSize.Y

            if Y == 0 then
                return
            end

            u35 = Y
            u11(Y)
        end,
        {}
    )
    local v5 = {u10}
    local u33 = React.useCallback(
        function(a1)
            -- Line: 56
            -- upvalues: getSlotsHiddenOnScroll (upval), u22 (val), u10 (val), u16 (val)
            -- types: a1: userdata
            local v1 = a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y
            local v2 = getSlotsHiddenOnScroll.getNextState(u22.current, a1.CanvasPosition.Y, v1, u10)
            u22.current = v2

            u16(v2.isHidden)
        end,
        v5
    )
    local u38 = React.useCallback(
        function() -- Line: 64; upvalues: u22 (val), getSlotsHiddenOnScroll (upval), u16 (val)
            u22.current = getSlotsHiddenOnScroll.getInitialState()
            u16(false)
        end,
        {}
    )
    local useEffect = React.useEffect
    local v6 = {a1.contentKey, u38}

    useEffect(
        function() -- Line: 70; upvalues: u38 (val)
            u38()
        end,
        v6
    )

    useSlidingOffset(v3, if not u15 then 0 else -u10, u15)

    v6 = {u10, u15, u33, u38}
    v5 = React.useMemo(
        function() -- Line: 76; upvalues: u10 (val), u15 (val), u33 (val), u38 (val)
            return {contentInsetTop = u10, isRowHidden = u15, onContentScrolled = u33, showRow = u38}
        end,
        v6
    )
    local v7 = {
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, v2.Padding.Medium),
                PaddingBottom = UDim.new(0, v2.Padding.Medium),
                PaddingLeft = UDim.new(0, v2.Padding.XLarge),
                PaddingRight = UDim.new(0, v2.Padding.XLarge),
            }
        ),
    }
    local v8 = nil
    local v9 = nil
    local v10 = a1

    for i, j in a1.slots, v8, v9 do
        v1 = tostring(j.id)
        v7[v1] = (React.createElement(
            ItemSlotCard,
            {
                id = j.id,
                text = j.text,
                slotType = j.slotType,
                slotContent = j.content,
                onActivated = v10.onSlotActivated,
                selected = v10.activeSlotIds[j.id] == true,
                LayoutOrder = i,
            }
        ))
    end

    return React.createElement(
        Foundation.View,
        {tag = "size-full clip"},
        {
            ContentContainer = React.createElement(
                Foundation.View,
                {tag = "size-full", ZIndex = 1},
                {
                    Provider = React.createElement(
                        ItemSlotsLayoutContext.Provider,
                        {value = v5},
                        v10.children
                    ),
                }
            ),
            SlotsContainer = React.createElement(
                Foundation.View,
                {
                    tag = "size-full-0 auto-y bg-surface-100",
                    ZIndex = 2,
                    onAbsoluteSizeChanged = v4,
                    ref = v3,
                    testId = v10.testId,
                },
                {
                    Slots = React.createElement(
                        Foundation.ScrollView,
                        {
                            tag = "size-full-0 auto-y bg-shift-100",
                            layout = {
                                FillDirection = Enum.FillDirection.Horizontal,
                                Padding = UDim.new(0, v2.Gap.Small),
                                SortOrder = Enum.SortOrder.LayoutOrder,
                            },
                            scroll = {
                                AutomaticSize = Enum.AutomaticSize.Y,
                                AutomaticCanvasSize = Enum.AutomaticSize.X,
                                CanvasSize = UDim2.fromScale(0, 0),
                                ScrollingDirection = Enum.ScrollingDirection.X,
                                scrollBarVisibility = Visibility.None,
                            },
                        },
                        v7
                    ),
                }
            ),
        }
    )
end