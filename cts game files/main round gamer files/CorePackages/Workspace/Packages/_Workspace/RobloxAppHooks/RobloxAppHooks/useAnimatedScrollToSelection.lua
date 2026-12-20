-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxAppHooks.RobloxAppHooks.useAnimatedScrollToSelection
-- Decompile time: 22.88 ms

local Parent = script:FindFirstAncestor("RobloxAppHooks").Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local userScrollInput = require(script.Parent.userScrollInput)
local FFlagFriendsDeepLinkScrollToCandidates = (require(Parent.SharedFlags)).FFlagFriendsDeepLinkScrollToCandidates
local u21 = {dampingRatio = 1, frequency = 3}

local function calculateTargetScrollOffset(a1, a2, a3, a4, a5)
    -- Line: 14
    -- types: a1: userdata, a2: userdata, a4: number, a5: number
    local v1 = if a3 ~= Enum.ScrollingDirection.X then
        a1.CanvasPosition.Y + (a2.AbsolutePosition.Y - a1.AbsolutePosition.Y)
    else
        a1.CanvasPosition.X + (a2.AbsolutePosition.X - a1.AbsolutePosition.X)

    if v1 < a5 then
        return 0
    end

    return (math.max(v1 - a4, 0))
end

return function(a1, a2, a3, a4)
    -- Line: 32
    -- upvalues: u21 (val), FFlagFriendsDeepLinkScrollToCandidates (val), React (val), ReactOtter (val)
    -- upvalues: userScrollInput (val)
    -- types: a2: number?, a3: number?
    local v1, v2
    local u4 = a2 or 0
    local u5 = a3 or 0
    local u7 = if not a4 then u21 else a4
    local u13 = if not FFlagFriendsDeepLinkScrollToCandidates then nil else React.useRef(nil)
    local u21_2 = if not FFlagFriendsDeepLinkScrollToCandidates then
        nil
    else
        React.useCallback(
            function() -- Line: 47; upvalues: u13 (val)
                if u13.current then
                    u13.current()
                end
            end,
            {}
        )
    local u27, u28 = ReactOtter.useAnimatedBinding(0, u21_2)

    if FFlagFriendsDeepLinkScrollToCandidates then
        v2 = {u21_2}
        React.useEffect(
            function() -- Line: 56; upvalues: u21_2 (val)
                return u21_2
            end,
            v2
        )
    end

    v2 = {u4, a1, u5, u7}
    local v3 = React.useCallback(
        function(a1_2, a2, a3, a4)
            -- Line: 62
            -- upvalues: a1 (val), u4 (val), u5 (val), u28 (val), ReactOtter (upval), u7 (val)
            -- types: a1_2: userdata, a2: boolean, a3: userdata?, a4: userdata?
            if a2 then
                return
            end

            if a4 and a4:IsDescendantOf(a1_2) then
                local v1 = if a1 ~= Enum.ScrollingDirection.X then
                    a1_2.CanvasPosition.Y
                        + (a4.AbsolutePosition.Y - a1_2.AbsolutePosition.Y)
                else
                    a1_2.CanvasPosition.X
                        + (a4.AbsolutePosition.X - a1_2.AbsolutePosition.X)
                local v2 = if not (v1 < u5) then math.max(v1 - u4, 0) else 0

                u28(ReactOtter.spring(v2, u7))
            end
        end,
        v2
    )

    if not FFlagFriendsDeepLinkScrollToCandidates then
        v1 = nil
    else
        local v4 = {u4, a1, u5, u7, u27, u21_2}
        v1 = React.useCallback(
            function(a1_2, a2, a3)
                -- Line: 85
                -- upvalues: a1 (val), u4 (val), u5 (val), u21_2 (val), u27 (val), u28 (val), ReactOtter (upval)
                -- upvalues: u7 (val), userScrollInput (upval), u13 (val)
                -- types: a1_2: userdata, a2: userdata
                local function getAxis(a1_2) -- Line: 90; upvalues: a1 (upval); types: a1_2: userdata
                    if a1 == Enum.ScrollingDirection.X then
                        return a1_2.X
                    end

                    return a1_2.Y
                end

                local v1 = if a1 ~= Enum.ScrollingDirection.X then
                    a1_2.CanvasPosition.Y
                        + (a2.AbsolutePosition.Y - a1_2.AbsolutePosition.Y)
                else
                    a1_2.CanvasPosition.X
                        + (a2.AbsolutePosition.X - a1_2.AbsolutePosition.X)
                local AbsoluteCanvasSize = a1_2.AbsoluteCanvasSize
                local X = if a1 ~= Enum.ScrollingDirection.X then
                    AbsoluteCanvasSize.Y
                else
                    AbsoluteCanvasSize.X
                local AbsoluteWindowSize = a1_2.AbsoluteWindowSize
                local v2 = math.clamp(if not (v1 < u5) then math.max(v1 - u4, 0) else 0, 0, (math.max(X - (if a1 ~= Enum.ScrollingDirection.X then AbsoluteWindowSize.Y else AbsoluteWindowSize.X), 0)))

                u21_2()

                local v3 = u27:getValue()
                local CanvasPosition = a1_2.CanvasPosition
                local X_3 = if a1 ~= Enum.ScrollingDirection.X then
                    CanvasPosition.Y
                else
                    CanvasPosition.X

                if 1 < (math.abs(v3 - X_3)) then
                    u28(ReactOtter.instant(v2))
                    return
                end

                local v4 = a3 or u7
                u28(ReactOtter.spring(v2, v4))

                local function interrupt()
                    -- Line: 116
                    -- upvalues: u21_2 (upval), u28 (upval), ReactOtter (upval), a1_2 (val), a1 (upval)
                    u21_2()

                    local v1 = u28
                    local instant = ReactOtter.instant
                    local CanvasPosition = a1_2.CanvasPosition

                    v1(instant(if a1 ~= Enum.ScrollingDirection.X then CanvasPosition.Y else CanvasPosition.X))
                end

                local UserInputService = game:GetService("UserInputService")
                local u111 = {}
                v4 = UserInputService.InputBegan:Connect(function(a1_3)
                    -- Line: 122
                    -- upvalues: userScrollInput (upval), u21_2 (upval), u28 (upval), ReactOtter (upval), a1_2 (val)
                    -- upvalues: a1 (upval)
                    -- types: a1_3: userdata
                    if userScrollInput.isUserInput(a1_3) then
                        u21_2()

                        local v1 = u28
                        local instant = ReactOtter.instant
                        local CanvasPosition = a1_2.CanvasPosition

                        v1(instant(if a1 ~= Enum.ScrollingDirection.X then CanvasPosition.Y else CanvasPosition.X))
                    end
                end)
                local InputChanged = UserInputService.InputChanged
                u111[1] = v4
                u111[2] = InputChanged:Connect(function(a1_3)
                    -- Line: 127
                    -- upvalues: userScrollInput (upval), u21_2 (upval), u28 (upval), ReactOtter (upval), a1_2 (val)
                    -- upvalues: a1 (upval)
                    -- types: a1_3: userdata
                    if userScrollInput.isUserScroll(a1_3) then
                        u21_2()

                        local v1 = u28
                        local instant = ReactOtter.instant
                        local CanvasPosition = a1_2.CanvasPosition

                        v1(instant(if a1 ~= Enum.ScrollingDirection.X then CanvasPosition.Y else CanvasPosition.X))
                    end
                end)

                function u13.current() -- Line: 133; upvalues: u13 (upval), u111 (val)
                    u13.current = nil

                    for i, j in u111 do
                        j:Disconnect()
                    end
                end
            end,
            v4
        )
    end

    local v5 = {a1}

    return React.useMemo(
        function() -- Line: 151; upvalues: u27 (val), a1 (val)
            return u27:map(function(a1_2) -- Line: 152; upvalues: a1 (upval); types: a1_2: number
                if a1 == Enum.ScrollingDirection.X then
                    return (Vector2.new(a1_2, 0))
                end

                return (Vector2.new(0, a1_2))
            end)
        end,
        v5
    ), v3, v1
end