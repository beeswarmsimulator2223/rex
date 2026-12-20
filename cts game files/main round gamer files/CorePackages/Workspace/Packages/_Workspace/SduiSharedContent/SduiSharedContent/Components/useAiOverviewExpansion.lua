-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.useAiOverviewExpansion
-- Decompile time: 5.61 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local u12 = {dampingRatio = 0.9, frequency = 6}

return function(a1) -- Line: 32; upvalues: React (val), ReactOtter (val), u12 (val); types: a1: table
    local sectionGap = if not a1.hasHeader then
        0
    else
        if not a1.hasExpandableBody then 0 else a1.sectionGap
    local v1, u9 = React.useState(false)
    local v2, u14 = React.useState(false)
    local u18 = React.useRef(false)
    local v3, u23 = React.useState(nil)
    local v4, u28 = React.useState(nil)
    local v5 = React.useCallback(
        function(a1) -- Line: 40; upvalues: u28 (val); types: a1: userdata
            u28(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v6 = React.useCallback(
        function(a1) -- Line: 43; upvalues: u23 (val); types: a1: userdata
            u23(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local compactHeight = a1.compactHeight
    local buttonHeight = a1.buttonHeight
    local v7 = false

    if compactHeight ~= nil then
        v7 = compactHeight > 0
    end

    local u53 = v3 or 0
    local v8 = if not a1.hasHeader then 0 else (v4 or 0) + sectionGap
    local v9 = buttonHeight + a1.sectionGap
    local v10 = not v7 or not a1.hasHeader or v4 ~= nil
    local v11 = not v7 or not a1.hasExpandableBody or v3 ~= nil
    local v12 = if not v7 then
        0
    else
        math.max(0, (if not v7 then 0 else compactHeight) - v8 - v9)
    local u122 = v7

    if u122 then
        u122 = v10

        if u122 then
            u122 = v11

            if u122 then
                u122 = false

                if v12 > 0 then
                    u122 = v12 + 1 < u53
                end
            end
        end
    end

    local hasExpandableBody = v7 and a1.hasExpandableBody and not v1 and not (v10 and v11)
    local v13 = u122 and not v1
    local u159 = u122

    if u159 then
        u159 = v1

        if u159 then
            u159 = not v2
        end
    end

    local v14 = hasExpandableBody or v13 or u159
    local reducedMotion = a1.reducedMotion
    local u192 = if not v1 then if not v14 then 0 else v12 else u53
    local v15 = React.useCallback(
        function() -- Line: 78; upvalues: u18 (val), u14 (val)
            if u18.current then
                u18.current = false
                u14(true)
            end
        end,
        {}
    )
    local v16, u228 = ReactOtter.useAnimatedBinding(u192, v15)
    local v17 = {u53, u122, reducedMotion, u228}
    local v18 = React.useCallback(
        function()
            -- Line: 88
            -- upvalues: u9 (val), u122 (val), reducedMotion (val), u18 (val), u14 (val), u228 (val), ReactOtter (upval)
            -- upvalues: u53 (val), u12 (upval)
            u9(true)

            if not u122 then
                return
            end

            if reducedMotion then
                u18.current = false
                u14(true)
                u228((ReactOtter.instant(u53)))

                return
            end

            u18.current = true
            u14(false)
            u228((ReactOtter.spring(u53, u12)))
        end,
        v17
    )
    local v19 = {u192, u159, u228}

    React.useLayoutEffect(
        function() -- Line: 110; upvalues: u159 (val), u18 (val), u228 (val), ReactOtter (upval), u192 (val)
            if u159 then
                return
            end

            u18.current = false
            u228((ReactOtter.instant(u192)))
        end,
        v19
    )

    return {
        isCompact = v13,
        shouldReserveCompactHeight = hasExpandableBody or v13,
        useCompactViewport = v14,
        animatedViewportHeight = v16,
        onExpand = v18,
        onHeaderAbsoluteSizeChanged = v5,
        onContentAbsoluteSizeChanged = v6,
    }
end