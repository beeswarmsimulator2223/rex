-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.DescriptionWithChips.DescriptionCollapseFrame
-- Decompile time: 2.23 ms

local AvatarExperienceUIKit = script:FindFirstAncestor("AvatarExperienceUIKit")
local Parent = AvatarExperienceUIKit.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Foundation = require(Parent.Foundation)
local makeOtterSpringValue = require(AvatarExperienceUIKit.Utils.makeOtterSpringValue)
local View = Foundation.View
local u20 = {dampingRatio = 1, frequency = 3.5}

local function toFullWidthSize(a1) -- Line: 21; types: a1: number
    return UDim2.new(1, 0, 0, a1)
end

return function(a1)
    -- Line: 33
    -- upvalues: ReactOtter (val), React (val), makeOtterSpringValue (val), u20 (val), toFullWidthSize (val), View (val)
    -- types: a1: table
    local u4, u5 = ReactOtter.useAnimatedBinding(a1.height)
    local u9 = React.useRef(a1.isExpanded)
    local useEffect = React.useEffect
    local v1 = {a1.height, a1.isExpanded}

    useEffect(
        function()
            -- Line: 37
            -- upvalues: u9 (val), a1 (val), u5 (val), makeOtterSpringValue (upval), u20 (upval), ReactOtter (upval)
            if u9.current == a1.isExpanded then
                u5((ReactOtter.instant(a1.height)))
                return
            end

            u9.current = a1.isExpanded
            u5(makeOtterSpringValue(a1.height, u20))
        end,
        v1
    )

    return React.createElement(
        View,
        {
            tag = "clip",
            Size = React.useMemo(
                function() -- Line: 46; upvalues: u4 (val), toFullWidthSize (upval)
                    return u4:map(toFullWidthSize)
                end,
                {u4}
            ),
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId,
        },
        a1.children
    )
end