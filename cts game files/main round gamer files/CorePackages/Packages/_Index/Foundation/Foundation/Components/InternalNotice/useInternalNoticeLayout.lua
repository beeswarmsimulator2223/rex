-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalNotice.useInternalNoticeLayout
-- Decompile time: 3.81 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Breakpoint = require(Foundation.Enums.Breakpoint)
local BreakpointConfig = require(Foundation.Utility.Responsive.BreakpointConfig)

require(Foundation.Components.Types)

local useAbsoluteSize = require(Foundation.Utility.useAbsoluteSize)
local u28 = BreakpointConfig.widths[Breakpoint.XSmall]

return function(a1) -- Line: 26; upvalues: useAbsoluteSize (val), React (val), u28 (val); types: a1: function?
    local v1, v2 = useAbsoluteSize(a1)
    local v3, u9 = React.useState(0)
    local v4 = React.useCallback(
        function(a1) -- Line: 30; upvalues: u9 (val); types: a1: userdata
            u9(a1.AbsoluteSize.X)
        end,
        {}
    )
    local v5, u19 = React.useState(0)
    local v6 = React.useCallback(
        function(a1) -- Line: 35; upvalues: u19 (val); types: a1: userdata
            u19(a1.AbsoluteSize.X)
        end,
        {}
    )
    local v7 = false

    if 0 < v1.X then
        v7 = v1.X <= u28
    end

    local v8 = v1.X * 0.30000000000000004
    local v9 = false

    if v8 > 0 then
        v9 = v8 < v3
    end

    local v10 = v7 or v9

    return {
        isStacked = v10,
        onNoticeAbsoluteSizeChanged = v2,
        onStackedColumnAbsoluteSizeChanged = v6,
        measureInlineLink = if v10 then nil else v4,
        stackedLinkConstraint = if not v10 or not (v5 > 0) then nil else {MaxSize = Vector2.new(v5, (1 / 0))},
    }
end