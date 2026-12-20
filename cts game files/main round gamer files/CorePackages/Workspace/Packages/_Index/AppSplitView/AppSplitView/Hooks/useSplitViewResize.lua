-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppSplitView.AppSplitView.Hooks.useSplitViewResize
-- Decompile time: 5.97 ms

local AppSplitView = script:FindFirstAncestor("AppSplitView")
local Parent = AppSplitView.Parent
local React = require(Parent.React)
local FFlagSplitPaneKeepRootStackMounted = require(Parent.SharedFlags).FFlagSplitPaneKeepRootStackMounted
local Enums = require(AppSplitView.Common.Enums)

local function toSupportSize(a1) -- Line: 11; types: a1: number
    return UDim2.new(0, a1, 1, 0)
end

return function(a1)
    -- Line: 23
    -- upvalues: Enums (val), React (val), FFlagSplitPaneKeepRootStackMounted (val), toSupportSize (val)
    -- types: a1: table
    local navWidth = a1.navWidth
    local supportWidth = a1.supportWidth
    local variant = a1.variant or Enums.SplitVariant.SplitRight
    local u12 = variant == Enums.SplitVariant.SplitRight
    local v1, u23 = React.useState(a1.hasWidthOverride == true)
    local u30, u31 = React.useBinding(supportWidth)
    local u35, u36 = React.useBinding(supportWidth)
    local u40 = React.useRef(supportWidth)
    local u45 = React.useRef(a1)
    u45.current = a1
    local useEffect = React.useEffect
    local v2 = {a1.hasWidthOverride}

    useEffect(
        function() -- Line: 36; upvalues: a1 (val), u23 (val)
            if a1.hasWidthOverride then
                u23(true)
            end
        end,
        v2
    )

    if FFlagSplitPaneKeepRootStackMounted then
        v2 = {supportWidth}
        React.useLayoutEffect(
            function() -- Line: 45; upvalues: supportWidth (val), u40 (val), u36 (val), u31 (val)
                if supportWidth > 0 and u40.current == 0 then
                    u40.current = supportWidth
                    u36(supportWidth)
                    u31(supportWidth)
                end
            end,
            v2
        )
    end

    v2 = {supportWidth}
    React.useEffect(
        function() -- Line: 54; upvalues: u31 (val), supportWidth (val), u40 (val), u36 (val)
            u31(supportWidth)

            if supportWidth == 0 then
                u40.current = 0
                u36(0)
            end
        end,
        v2
    )

    local v3 = React.useCallback(
        function(a1) -- Line: 62; upvalues: u40 (val), u36 (val); types: a1: userdata
            local X = a1.AbsoluteSize.X
            u40.current = X

            u36(X)
        end,
        {}
    )
    local v4 = React.useCallback(
        function(a1)
            -- Line: 68
            -- upvalues: u23 (val), u45 (val), Enums (upval), u31 (val), u40 (val)
            -- types: a1: userdata
            u23(true)
            u31(u40.current + (if not ((u45.current.variant or Enums.SplitVariant.SplitRight) == Enums.SplitVariant.SplitRight) then 1 else -1) * a1.X)
        end,
        {}
    )
    v2 = React.useCallback(
        function() -- Line: 76; upvalues: u45 (val), u40 (val)
            local current = u45.current

            if current.onSupportPaneWidthChanged then
                current.onSupportPaneWidthChanged(u40.current)
            end
        end,
        {}
    )
    local v5 = {navWidth}
    local u95 = React.useCallback(
        function(a1) -- Line: 83; upvalues: navWidth (val); types: a1: number
            return UDim2.new(0, navWidth + a1, 0, 0)
        end,
        v5
    )
    local v6 = {navWidth}
    local u101 = React.useCallback(
        function(a1) -- Line: 87; upvalues: navWidth (val); types: a1: number
            return UDim2.new(1, -(navWidth + a1), 1, 0)
        end,
        v6
    )
    local v7 = {navWidth, u12}
    local u111 = React.useCallback(
        function(a1) -- Line: 91; upvalues: u12 (val), navWidth (val); types: a1: number
            local v1 = if not u12 then navWidth + a1 - 12 else -a1 - 12

            if u12 then
                return (UDim2.new(1, v1, 0, 0))
            end

            return (UDim2.new(0, v1, 0, 0))
        end,
        v7
    )
    local u116 = React.useCallback(
        function(a1) -- Line: 96; types: a1: number
            return UDim2.new(1, -a1, 0, 0)
        end,
        {}
    )
    local v8 = {u12, navWidth, u95}
    v7 = React.useMemo(
        function() -- Line: 100; upvalues: u12 (val), navWidth (val), u35 (val), u95 (val)
            if u12 then
                return (UDim2.new(0, navWidth, 0, 0))
            end

            return (u35:map(u95))
        end,
        v8
    )
    local v9 = {u101}
    local v10 = React.useMemo(
        function() -- Line: 104; upvalues: u35 (val), u101 (val)
            return u35:map(u101)
        end,
        v9
    )
    local v11 = {u12, navWidth, u116}
    v8 = React.useMemo(
        function() -- Line: 108; upvalues: u12 (val), u35 (val), u116 (val), navWidth (val)
            if u12 then
                return (u35:map(u116))
            end

            return (UDim2.new(0, navWidth, 0, 0))
        end,
        v11
    )
    v9 = React.useMemo(
        function() -- Line: 112; upvalues: u30 (val), toSupportSize (upval)
            return u30:map(toSupportSize)
        end,
        {}
    )
    local v12 = {u111}

    return {
        resizerHitWidth = 24,
        contentPosition = v7,
        contentSize = v10,
        supportPosition = v8,
        supportSize = if not v1 then nil else v9,
        resizerPosition = React.useMemo(
            function() -- Line: 117; upvalues: u35 (val), u111 (val)
                return u35:map(u111)
            end,
            v12
        ),
        onSupportAbsoluteSizeChanged = v3,
        onResizerDrag = v4,
        onResizerDragEnd = v2,
    }
end