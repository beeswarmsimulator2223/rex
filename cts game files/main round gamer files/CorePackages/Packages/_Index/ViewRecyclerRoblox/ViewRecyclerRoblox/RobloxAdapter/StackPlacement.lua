-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.StackPlacement
-- Decompile time: 18.42 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact085 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact085
local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local ViewRecycler = require(ViewRecyclerRoblox.Parent.ViewRecycler)
local CanvasItemPlacer = require(ViewRecyclerRoblox.RobloxAdapter.CanvasItemPlacer)
local HostPresentationPhase = require(ViewRecyclerRoblox.RobloxAdapter.HostPresentationPhase)
local transparentFrame = require(ViewRecyclerRoblox.RobloxAdapter.transparentFrame)
local Axis = ViewRecycler.Axis
local u40 = {}

function u40.isPlacedFromLayoutOffsets(a1) -- Line: 72
    local v1 = false

    if a1.index ~= nil then
        v1 = a1.canvasPlacement.mainAxisOffset == nil
    end

    return v1
end

local u43 = UDim2.new()

local function createStackFrame(a1, a2, a3, a4)
    -- Line: 78
    -- upvalues: transparentFrame (val)
    -- types: a1: string, a2: boolean, a3: number, a4: userdata
    local v1 = transparentFrame(a1)
    local v2 = if not a2 then UDim2.fromScale(0, 1) else UDim2.fromScale(1, 0)
    v1.Size = v2
    v1.AutomaticSize = if not a2 then Enum.AutomaticSize.X else Enum.AutomaticSize.Y
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.FillDirection = if not a2 then
        Enum.FillDirection.Horizontal
    else
        Enum.FillDirection.Vertical
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
    UIListLayout.Padding = UDim.new(0, a3)
    UIListLayout.Parent = v1
    v1.Parent = a4

    return v1
end

function u40.new(a1, a2, a3, a4)
    -- Line: 95
    -- upvalues: Axis (val), transparentFrame (val), createStackFrame (val), FFlagViewRecyclerReact084 (val), u40 (val)
    -- upvalues: FFlagViewRecyclerReact085 (val), ViewRecycler (val), HostPresentationPhase (val)
    -- upvalues: CanvasItemPlacer (val), u43 (val)
    -- types: a1: userdata, a3: number, a4: boolean
    local u7 = a2 == Axis.Y
    local ViewRecyclerStack = transparentFrame("ViewRecyclerStack")
    ViewRecyclerStack.Size = UDim2.fromScale(1, 1)
    local u22 = createStackFrame("Leading", u7, a3, ViewRecyclerStack)
    u22.AnchorPoint = if not u7 then Vector2.xAxis else Vector2.yAxis
    local u35 = createStackFrame("Trailing", u7, a3, ViewRecyclerStack)
    ViewRecyclerStack.Parent = a1
    local UIListLayout = u22:FindFirstChildOfClass("UIListLayout")
    local UIListLayout_2 = u35:FindFirstChildOfClass("UIListLayout")
    local u46 = 1
    local u47 = 0
    local u48 = 1
    local u49 = {}
    local u50 = {}
    local u51 = {}
    local u52 = 0
    local u53 = {}
    local u60 = nil

    if FFlagViewRecyclerReact084 then
        u60 = setmetatable(
            {},
            {__mode = "k"}
        )
    end

    local u61 = {}
    local u62 = {}
    local u63 = {}
    local u64 = {}
    local u65 = false
    local u66 = true
    local u67 = nil

    local function frameFor(a1) -- Line: 128; upvalues: u48 (ref), u22 (val), u35 (val); types: a1: number
        if a1 < u48 then
            return u22
        end

        return u35
    end

    local function contains(a1) -- Line: 132; upvalues: u46 (ref), u47 (ref); types: a1: number
        local v1 = false

        if u46 <= a1 then
            v1 = a1 <= u47
        end

        return v1
    end

    local function releasePlaceholder(a1) -- Line: 136; upvalues: u62 (val), u63 (val); types: a1: number
        local v1 = u62[a1]

        if v1 ~= nil then
            u62[a1] = nil
            v1.Parent = nil

            table.insert(u63, v1)
        end
    end

    local function refresh(a1)
        -- Line: 145
        -- upvalues: u46 (ref), u47 (ref), u61 (val), u62 (val), u63 (val), transparentFrame (upval), u51 (val)
        -- upvalues: u50 (val), u49 (ref), u7 (val), u48 (ref), u22 (val), u35 (val)
        -- types: a1: number
        local v1 = false

        if u46 <= a1 then
            v1 = a1 <= u47
        end

        if v1 then
            v1 = u61[a1] or 0

            if not (v1 > 0) then
                v1 = u62[a1]

                if v1 == nil then
                    v1 = table.remove(u63)

                    if v1 == nil then
                        v1 = transparentFrame("Placeholder")
                    end

                    u62[a1] = v1
                end

                local v2 = u51[a1] or 0
                local v3 = if not u50[a1] then
                    (math.round(v2 + (u49[a1] or 0))) - math.round(v2)
                else
                    0
                local v4 = if not u7 then UDim2.new(0, v3, 1, 0) else UDim2.new(1, 0, 0, v3)

                if v1.Size ~= v4 then
                    v1.Size = v4
                end

                if v1.LayoutOrder ~= a1 then
                    v1.LayoutOrder = a1
                end

                local v5 = if not (a1 < u48) then u35 else u22

                if v1.Parent ~= v5 then
                    v1.Parent = v5
                end

                return
            end
        end

        v1 = u62[a1]

        if v1 ~= nil then
            u62[a1] = nil
            v1.Parent = nil

            table.insert(u63, v1)
        end
    end

    local function setOffset(a1, a2) -- Line: 175; upvalues: u52 (ref), u7 (val); types: a1: userdata, a2: number
        local v1 = math.round(a2 + u52)
        local v2 = if not u7 then UDim2.fromOffset(v1, 0) else UDim2.fromOffset(0, v1)

        if a1.Position ~= v2 then
            a1.Position = v2
        end
    end

    local function positionFrames()
        -- Line: 183
        -- upvalues: u51 (val), u48 (ref), u22 (val), a3 (val), u52 (ref), u7 (val), u35 (val)
        local v1 = u51[u48] or 0
        local v2 = u22
        local v3 = math.round(v1 - a3 + u52)
        local v4 = if not u7 then UDim2.fromOffset(v3, 0) else UDim2.fromOffset(0, v3)

        if v2.Position ~= v4 then
            v2.Position = v4
        end

        v2 = u35
        local v5 = math.round(v1 + u52)
        v3 = if not u7 then UDim2.fromOffset(v5, 0) else UDim2.fromOffset(0, v5)

        if v2.Position ~= v3 then
            v2.Position = v3
        end
    end

    local function setOccupying(a1, a2)
        -- Line: 189
        -- upvalues: u61 (val), u64 (val)
        -- types: a1: number?, a2: number?
        if a2 == a1 then
            return
        end

        if a2 ~= nil then
            u61[a2] = u61[a2] - 1

            if u61[a2] == 0 then
                u61[a2] = nil
            end

            u64[a2] = true
        end

        if a1 ~= nil then
            u61[a1] = (u61[a1] or 0) + 1
            u64[a1] = true
        end
    end

    return {
        matches = function(a1, a2_2, a3_2, a4_2) -- Line: 207; upvalues: ViewRecyclerStack (val), a2 (val), a3 (val), a4 (val)
            local v1 = false

            if ViewRecyclerStack.Parent == a1 then
                v1 = false

                if a2_2 == a2 then
                    v1 = false

                    if a3_2 == a3 then
                        v1 = a4_2 == a4
                    end
                end
            end

            return v1
        end,
        setWindow = function(a1, a2)
            -- Line: 213
            -- upvalues: u50 (val), u40 (upval), FFlagViewRecyclerReact085 (upval), ViewRecycler (upval), u46 (ref)
            -- upvalues: u47 (ref), u49 (ref), u48 (ref), u51 (val), a3 (val), u52 (ref), u65 (ref), u66 (ref)
            -- upvalues: u22 (val), u7 (val), u35 (val)
            local index_2, state
            local v1 = (1 / 0)
            local v2 = (-1 / 0)
            local v3 = 0
            local v4 = {}

            table.clear(u50)

            local mountedRange = a1.mountedRange
            local mountedViews = a1.mountedViews
            local v5 = nil
            local v6 = nil
            local v7, v8 = a1, a2

            for i, j in mountedViews, v5, v6 do
                state = j.state
                index_2 = state.index

                if index_2 ~= nil then
                    if u40.isPlacedFromLayoutOffsets(state)
                        or mountedRange.firstIndex <= index_2 and index_2 <= mountedRange.lastIndex then
                        v4[index_2] = state.itemLayout.length

                        if FFlagViewRecyclerReact085 and state.arriving then
                            u50[index_2] = true
                        end

                        if index_2 < v1 then
                            v1 = index_2
                            v3 = state.itemLayout.startOffset + state.contentStartOffset
                        end

                        v2 = math.max(v2, index_2)
                    end
                end
            end

            if v2 < v1 then
                v1 = 1
                v2 = 0
                v3 = 0
            end

            local scrollAnchor = v7.scrollAnchor
            u46 = v1
            u47 = v2
            u49 = v4
            u48 = math.clamp(if scrollAnchor ~= nil then if scrollAnchor.alignment ~= ViewRecycler.ScrollAlignment.End then scrollAnchor.index else scrollAnchor.index + 1 else v1, v1, (math.max(v1, v2 + 1)))

            table.clear(u51)

            v6 = v3
            local v9 = v2 + 1

            for k = v1, v9 do
                u51[k] = v6
                v6 = v6 + ((v4[k] or 0) + a3)
            end

            u52 = v8
            u65 = true
            u66 = true
            v9 = u51[u48] or 0
            local v10 = u22
            local v11 = math.round(v9 - a3 + u52)
            local v12 = if not u7 then UDim2.fromOffset(v11, 0) else UDim2.fromOffset(0, v11)

            if v10.Position ~= v12 then
                v10.Position = v12
            end

            v10 = u35
            local v13 = math.round(v9 + u52)
            v11 = if not u7 then UDim2.fromOffset(v13, 0) else UDim2.fromOffset(0, v13)

            if v10.Position ~= v11 then
                v10.Position = v11
            end
        end,
        setOriginOffset = function(a1) -- Line: 263; upvalues: u52 (ref), u51 (val), u48 (ref), u22 (val), a3 (val), u7 (val), u35 (val)
            if a1 ~= u52 then
                u52 = a1
                local v1 = u51[u48] or 0
                local v2 = u22
                local v3 = math.round(v1 - a3 + u52)
                local v4 = if not u7 then
                    UDim2.fromOffset(v3, 0)
                else
                    UDim2.fromOffset(0, v3)

                if v2.Position ~= v4 then
                    v2.Position = v4
                end

                v2 = u35
                local v5 = math.round(v1 + u52)
                v3 = if not u7 then UDim2.fromOffset(v5, 0) else UDim2.fromOffset(0, v5)

                if v2.Position ~= v3 then
                    v2.Position = v3
                end
            end
        end,
        place = function(a1, a2_2, a3, a4_2)
            -- Line: 269
            -- upvalues: u53 (val), FFlagViewRecyclerReact084 (upval), u60 (ref), HostPresentationPhase (upval)
            -- upvalues: u46 (ref), u47 (ref), CanvasItemPlacer (upval), a2 (val), a4 (val), u43 (upval), u48 (ref)
            -- upvalues: u22 (val), u35 (val), u61 (val), u64 (val), u66 (ref)
            local index = a3.index
            local v1 = u53[a1]

            if v1 == nil then
                u53[a1] = {
                    inWindow = false,
                    visible = false,
                    index = index,
                    geometry = {},
                    restoreLayoutOrder = a1.LayoutOrder,
                }

                if FFlagViewRecyclerReact084 then
                    u60[a1] = nil
                end
            end

            local v2 = false

            if a4_2 == HostPresentationPhase.Presented then
                v2 = false

                if u46 <= index then
                    v2 = index <= u47
                end
            end

            local v3 = CanvasItemPlacer.getGeometry(a3.itemLayout, a3.canvasPlacement, a2, a4, 0, v1.geometry)
            v3.position = u43

            CanvasItemPlacer.place(a1, if not (index < u48) then u35 else u22, v3, a2_2, v2)

            local v4 = if not v2 then nil else index
            local index_2 = if not v1.visible then nil else v1.index

            if index_2 ~= v4 then
                if index_2 ~= nil then
                    u61[index_2] = u61[index_2] - 1

                    if u61[index_2] == 0 then
                        u61[index_2] = nil
                    end

                    u64[index_2] = true
                end

                if v4 ~= nil then
                    u61[v4] = (u61[v4] or 0) + 1
                    u64[v4] = true
                end
            end

            v1.index = index
            v4 = false

            if u46 <= index then
                v4 = index <= u47
            end

            v1.inWindow = v4
            v1.visible = v2

            if a1.LayoutOrder ~= index then
                a1.LayoutOrder = index
            end

            u66 = true

            return v2
        end,
        remove = function(a1)
            -- Line: 309
            -- upvalues: u53 (val), FFlagViewRecyclerReact084 (upval), u60 (ref), u61 (val), u64 (val), u66 (ref)
            local v1 = u53[a1]

            if v1 == nil then
                return
            end

            u53[a1] = nil

            if FFlagViewRecyclerReact084 then
                u60[a1] = true
            end

            local index = if not v1.visible then nil else v1.index

            if index ~= nil and index ~= nil then
                u61[index] = u61[index] - 1

                if u61[index] == 0 then
                    u61[index] = nil
                end

                u64[index] = true
            end

            a1.LayoutOrder = v1.restoreLayoutOrder
            u66 = true
        end,
        isStacked = function(a1) -- Line: 323; upvalues: u53 (val)
            return u53[a1] ~= nil
        end,
        isStackFrame = if not FFlagViewRecyclerReact084 then
            nil
        else
            function(a1) -- Line: 327; upvalues: u22 (val), u35 (val)
                local v1 = true

                if a1 ~= u22 then
                    v1 = a1 == u35
                end

                return v1
            end,
        getStaleHosts = function() -- Line: 331; upvalues: u53 (val), u46 (ref), u47 (ref), u48 (ref), u22 (val), u35 (val)
            local Parent, index, v1
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in u53, v3, v4 do
                index = j.index
                v1 = false

                if u46 <= index then
                    v1 = index <= u47
                end

                if v1 ~= j.inWindow then
                    table.insert(v2, i)
                else
                    Parent = i.Parent

                    if Parent ~= (if not (j.index < u48) then u35 else u22) then
                        table.insert(v2, i)
                    end
                end
            end

            return v2
        end,
        takeChanged = function() -- Line: 340; upvalues: UIListLayout (val), UIListLayout_2 (val), u66 (ref), u67 (ref)
            local v1 = UIListLayout.AbsoluteContentSize + UIListLayout_2.AbsoluteContentSize
            local v2 = u66 or v1 ~= u67
            u66 = false
            u67 = v1

            return v2
        end,
        commit = function()
            -- Line: 347
            -- upvalues: u65 (ref), u62 (val), u46 (ref), u47 (ref), u63 (val), refresh (val), u64 (val)
            local v1

            if not u65 then
                for i in u64 do
                    refresh(i)
                end

                table.clear(u64)

                return
            end

            u65 = false
            local v2 = nil
            local v3 = nil

            for j in u62, v2, v3 do
                v1 = false

                if u46 <= j then
                    v1 = j <= u47
                end

                if not v1 then
                    v1 = u62[j]

                    if v1 ~= nil then
                        u62[j] = nil
                        v1.Parent = nil

                        table.insert(u63, v1)
                    end
                end
            end

            local v4 = u47

            for k = u46, v4 do
                refresh(k)
            end

            table.clear(u64)
        end,
        destroy = function()
            -- Line: 366
            -- upvalues: u53 (val), FFlagViewRecyclerReact084 (upval), u60 (ref), u22 (val), u35 (val), a1 (val)
            -- upvalues: u61 (val), u62 (val), u63 (val), u50 (val), u64 (val), ViewRecyclerStack (val)
            local v1 = nil
            local v2 = nil

            for i, j in u53, v1, v2 do
                i.LayoutOrder = j.restoreLayoutOrder
            end

            if FFlagViewRecyclerReact084 then
                v1 = nil
                v2 = nil

                for k in u60, v1, v2 do
                    if k.Parent == u22 or k.Parent == u35 then
                        k.Parent = a1
                    end
                end

                table.clear(u60)
            end

            table.clear(u53)
            table.clear(u61)
            table.clear(u62)
            table.clear(u63)
            table.clear(u50)
            table.clear(u64)
            ViewRecyclerStack:Destroy()
        end,
    }
end

return u40