-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryChatSheetOverlay
-- Decompile time: 19.11 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local GuiService = game:GetService("GuiService")
local useTokens = Foundation.Hooks.useTokens

local function sameSnapPoints(a1, a2) -- Line: 39; types: a1: table, a2: table
    if #a1 ~= #a2 then
        return false
    end

    for i, j in a1 do
        if a2[i] ~= j then
            return false
        end
    end

    return true
end

local function useSheetBounds(a1, a2, a3, a4, a5, a6)
    -- Line: 51
    -- upvalues: useTokens (val), React (val)
    -- types: a1: table, a2: userdata?, a3: userdata?, a4: userdata?, a5: number, a6: function
    local u7 = useTokens()
    local onBoundsChanged = a1.onBoundsChanged
    local useEffect = React.useEffect
    local v1 = {a1.isOpen, a3, a4, a2, a5, u7, onBoundsChanged, a6}

    useEffect(
        function()
            -- Line: 61
            -- upvalues: a1 (val), a3 (val), a4 (val), a2 (val), onBoundsChanged (val), a6 (val), u7 (val), a5 (val)
            if a1.isOpen and a3 ~= nil and a4 ~= nil and a2 ~= nil then
                local function updateBounds()
                    -- Line: 67
                    -- upvalues: a2 (upval), a3 (upval), onBoundsChanged (upval), a6 (upval), a4 (upval), u7 (upval)
                    -- upvalues: a5 (upval)
                    local v1
                    local AbsolutePosition = a2.AbsolutePosition

                    if a3.AbsoluteSize.X < a2.AbsoluteSize.X - 1 then
                        onBoundsChanged(nil, if not (0 < a3.AbsoluteSize.X) then nil else a3.AbsolutePosition.X)

                        v1 = a3.AbsolutePosition - AbsolutePosition
                        a6({
                            rect = Rect.new(v1, v1 + a3.AbsoluteSize),
                            areaSize = a2.AbsoluteSize,
                        })

                        return
                    end

                    v1 = 0 < a4.AbsoluteSize.Y
                    onBoundsChanged(if not v1 then nil else a4.AbsolutePosition.Y - u7.Padding.Medium, nil)

                    local v2 = a2.AbsoluteSize.Y - a5
                    a6(
                        if not v1 then
                            nil
                        else
                            {
                                rect = Rect.new(Vector2.new(0, (math.max(0, v2 - u7.Size.Size_800))), a2.AbsoluteSize),
                                areaSize = a2.AbsoluteSize,
                            }
                    )
                end

                updateBounds()

                local u8 = {}

                for i, j in {a3, a4, a2} do
                    table.insert(u8, ((j:GetPropertyChangedSignal("AbsolutePosition")):Connect(updateBounds)))
                    table.insert(u8, ((j:GetPropertyChangedSignal("AbsoluteSize")):Connect(updateBounds)))
                end

                return function() -- Line: 94; upvalues: u8 (val), onBoundsChanged (upval), a6 (upval)
                    for i, j in u8 do
                        j:Disconnect()
                    end

                    onBoundsChanged(nil, nil)
                    a6(nil)
                end
            end

            onBoundsChanged(nil, nil)
            a6(nil)

            return nil
        end,
        v1
    )
end

return function(a1)
    -- Line: 104
    -- upvalues: Foundation (val), React (val), GuiService (val), useSheetBounds (val), ReactRoblox (val)
    -- types: a1: table
    local current_2, isBottomSheet, v1, v2, v3, v4
    local u4 = Foundation.Hooks.useOverlay()
    local v5, u9 = React.useState(nil)
    local v6, v7 = React.useState(nil)
    local v8, u19 = React.useState({})
    local v9 = {u4}

    React.useLayoutEffect(
        function() -- Line: 109; upvalues: u4 (val), u9 (val), GuiService (upval)
            if u4 == nil then
                return nil
            end

            local u7 = u4:FindFirstAncestorWhichIsA("ScreenGui")

            if not u7 then
                u7 = u4
            end

            local function updateLayout() -- Line: 114; upvalues: u9 (upval), u4 (upval), u7 (val), GuiService (upval)
                local v1 = u9
                local v2 = {
                    originY = u4.AbsolutePosition.Y,
                    screenHeight = u7.AbsoluteSize.Y,
                    availableHeight = u4.AbsoluteSize.Y,
                }
                local v3 = false

                if GuiService.ViewportDisplaySize == Enum.DisplaySize.Small then
                    v3 = u7.AbsoluteSize.X <= u7.AbsoluteSize.Y
                end

                v2.isBottomSheet = v3
                v1(v2)
            end

            updateLayout()

            local u12 = {}
            local v1 = (u4:GetPropertyChangedSignal("AbsolutePosition")):Connect(updateLayout)
            local v2 = (u4:GetPropertyChangedSignal("AbsoluteSize")):Connect(updateLayout)
            local v3 = (u7:GetPropertyChangedSignal("AbsoluteSize")):Connect(updateLayout)
            local PropertyChangedSignal_4 = GuiService:GetPropertyChangedSignal("ViewportDisplaySize")
            u12[1] = v1
            u12[2] = v2
            u12[3] = v3
            u12[4] = PropertyChangedSignal_4:Connect(updateLayout)

            return function() -- Line: 130; upvalues: u12 (val)
                for i, j in u12 do
                    j:Disconnect()
                end
            end
        end,
        v9
    )

    local v10, v11 = React.useState(nil)
    v9, v1 = React.useBinding(nil)
    local v12 = React.useCallback(
        function(a1, a2) -- Line: 138; upvalues: u19 (val); types: a1: userdata?, a2: userdata?
            u19({sheet = a1, content = a2})
        end,
        {}
    )
    local v13, v14 = React.useState(nil)
    local v15 = if a1.top == nil or v5 == nil then
        0
    else
        math.max(0, a1.top - v5.originY)
    local screenHeight = if v5 == nil then 0 else v5.screenHeight
    local availableHeight = if v5 == nil then 0 else v5.availableHeight
    local snapPoints = a1.snapPoints

    if screenHeight > 0 then
        for i, j in a1.snapPoints do
            table.insert(
                {},
                (math.max(2, (math.min(j * screenHeight, availableHeight - v15))))
            )
        end
    end

    local v16 = React.useRef(snapPoints)
    local current = v16.current

    if #current == #snapPoints then
        v4 = current

        for k, n in v4 do
            if snapPoints[k] ~= n then
                if true then
                    v16.current = snapPoints
                end

                current_2 = v16.current
                useSheetBounds(a1, v10, v8.sheet, v8.content, v13 or current_2[1], v1)

                isBottomSheet = false

                if v5 ~= nil then
                    isBottomSheet = v5.isBottomSheet
                end

                v3 = a1.renderSheet(current_2, v12, v14)
                v4 = if not isBottomSheet then v15 else 0

                return React.createElement(
                    React.Fragment,
                    nil,
                    {
                        Inset = if u4 == nil then
                            nil
                        else
                            ReactRoblox.createPortal(
                                React.createElement(
                                    Foundation.View,
                                    {
                                        ref = v11,
                                        Position = UDim2.fromOffset(0, v4),
                                        Size = UDim2.new(1, 0, 1, -v4),
                                        backgroundStyle = {Transparency = 1},
                                    },
                                    {
                                        Window = React.createElement(
                                            Foundation.View,
                                            {
                                                tag = "clip",
                                                Position = v9:map(function(a1) -- Line: 178; types: a1: table?
                                                    if a1 then
                                                        return (UDim2.fromOffset(a1.rect.Min.X, a1.rect.Min.Y))
                                                    end

                                                    return (UDim2.new())
                                                end),
                                                Size = v9:map(function(a1) -- Line: 181; types: a1: table?
                                                    if a1 then
                                                        return (UDim2.fromOffset(a1.rect.Width, a1.rect.Height))
                                                    end

                                                    return (UDim2.fromScale(1, 1))
                                                end),
                                                backgroundStyle = {Transparency = 1},
                                            },
                                            {
                                                Host = React.createElement(
                                                    Foundation.View,
                                                    {
                                                        testId = "Library.ChatOverlay",
                                                        ref = v7,
                                                        Position = v9:map(function(a1) -- Line: 191; types: a1: table?
                                                            if a1 then
                                                                return (UDim2.fromOffset(-a1.rect.Min.X, -a1.rect.Min.Y))
                                                            end

                                                            return (UDim2.new())
                                                        end),
                                                        Size = v9:map(function(a1) -- Line: 196; types: a1: table?
                                                            if a1 then
                                                                return (UDim2.fromOffset(a1.areaSize.X, a1.areaSize.Y))
                                                            end

                                                            return (UDim2.fromScale(1, 1))
                                                        end),
                                                        backgroundStyle = {Transparency = 1},
                                                    }
                                                ),
                                            }
                                        ),
                                    }
                                ),
                                u4
                            ),
                        Sheet = if v6 == nil then
                            nil
                        else
                            React.createElement(
                                Foundation.OverlayProvider,
                                {gui = v6},
                                v3
                            ),
                    }
                )
            end
        end

        v2 = true
    else
        v2 = false
    end

    if not v2 then
        v16.current = snapPoints
    end

    current_2 = v16.current
    useSheetBounds(a1, v10, v8.sheet, v8.content, v13 or current_2[1], v1)

    isBottomSheet = false

    if v5 ~= nil then
        isBottomSheet = v5.isBottomSheet
    end

    v3 = a1.renderSheet(current_2, v12, v14)
    v4 = if not isBottomSheet then v15 else 0

    return React.createElement(
        React.Fragment,
        nil,
        {
            Inset = if u4 == nil then
                nil
            else
                ReactRoblox.createPortal(
                    React.createElement(
                        Foundation.View,
                        {
                            ref = v11,
                            Position = UDim2.fromOffset(0, v4),
                            Size = UDim2.new(1, 0, 1, -v4),
                            backgroundStyle = {Transparency = 1},
                        },
                        {
                            Window = React.createElement(
                                Foundation.View,
                                {
                                    tag = "clip",
                                    Position = v9:map(function(a1) -- Line: 178; types: a1: table?
                                        if a1 then
                                            return (UDim2.fromOffset(a1.rect.Min.X, a1.rect.Min.Y))
                                        end

                                        return (UDim2.new())
                                    end),
                                    Size = v9:map(function(a1) -- Line: 181; types: a1: table?
                                        if a1 then
                                            return (UDim2.fromOffset(a1.rect.Width, a1.rect.Height))
                                        end

                                        return (UDim2.fromScale(1, 1))
                                    end),
                                    backgroundStyle = {Transparency = 1},
                                },
                                {
                                    Host = React.createElement(
                                        Foundation.View,
                                        {
                                            testId = "Library.ChatOverlay",
                                            ref = v7,
                                            Position = v9:map(function(a1) -- Line: 191; types: a1: table?
                                                if a1 then
                                                    return (UDim2.fromOffset(-a1.rect.Min.X, -a1.rect.Min.Y))
                                                end

                                                return (UDim2.new())
                                            end),
                                            Size = v9:map(function(a1) -- Line: 196; types: a1: table?
                                                if a1 then
                                                    return (UDim2.fromOffset(a1.areaSize.X, a1.areaSize.Y))
                                                end

                                                return (UDim2.fromScale(1, 1))
                                            end),
                                            backgroundStyle = {Transparency = 1},
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                    u4
                ),
            Sheet = if v6 == nil then
                nil
            else
                React.createElement(
                    Foundation.OverlayProvider,
                    {gui = v6},
                    v3
                ),
        }
    )
end