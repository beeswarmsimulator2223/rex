-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PeekView.PeekView.Scrim
-- Decompile time: 1.65 ms

local Parent = script:FindFirstAncestor("PeekView").Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens
local ReactOtter = require(Parent.ReactOtter)
local u21 = game:DefineFastFlag("RemovePeekViewScrimBorder", false)

return (React.forwardRef(function(a1, a2)
    -- Line: 16
    -- upvalues: useDesignTokens (val), React (val), ReactOtter (val), u21 (val)
    -- types: a1: table
    local v1 = useDesignTokens()
    local v2, v3 = React.useState(true)
    local u13 = v2
    local u14 = v3
    v2, v3 = ReactOtter.useAnimatedBinding(1)
    local u21_2 = v3
    local v4 = {u13}

    React.useEffect(
        function() -- Line: 22; upvalues: u21_2 (ref), ReactOtter (upval), u13 (ref)
            local v1 = if not u13 then 1 else 0.35
            u21_2(ReactOtter.spring(v1))
        end,
        v4
    )

    local createElement = React.createElement
    v4 = {
        ref = a2,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = v2,
        BackgroundColor3 = v1.Color.Common.Scrim.Color3,
        ClipsDescendants = false,
        Text = "",
        AutoButtonColor = false,
    }

    v4[React.Event.Activated] = function() -- Line: 34; upvalues: a1 (val), u14 (ref), u13 (ref)
        if a1.onActivated then
            a1.onActivated()
        end

        u14(not u13)
    end

    v4[React.Change.AbsoluteSize] = a1.onSizeChanged
    v4.BorderSizePixel = if not u21 then nil else 0

    return (createElement("TextButton", v4, a1.children))
end))