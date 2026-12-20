-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Hooks.useViewBreakpoints
-- Decompile time: 2.73 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local tutils = require(Parent.tutils)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local ViewType = require(AvatarExperienceInspectAndBuy.Enums.ViewType)

local function selectView(a1) -- Line: 32
    return a1.view
end

return function(a1)
    -- Line: 44
    -- upvalues: useTokens (val), React (val), ViewType (val), useSelector (val), selectView (val), tutils (val)
    -- types: a1: number
    local u2 = useTokens()
    local v1 = {a1}
    v1 = (React.useMemo(
        function() -- Line: 46; upvalues: ViewType (upval), a1 (val), u2 (val)
            local v1 = {}
            v1[ViewType.Wide] = {
                ContainerSize = UDim2.new(0, 800, 0.9, -a1),
                ContainerAnchorPoint = Vector2.new(0.5, 0.5),
                ContainerPosition = UDim2.new(0.5, 0, 0.5, a1 / 2),
                OverlaySize = UDim2.new(1, 0, 1, a1),
                OverlayPosition = UDim2.new(0, 0, 0, -a1),
            }
            v1[ViewType.WideLandscape] = {
                ContainerSize = UDim2.new(0.95, 0, 1, -a1),
                ContainerAnchorPoint = Vector2.new(0.5, 0),
                ContainerPosition = UDim2.new(0.5, 0, 0, a1 + u2.Padding.XSmall),
                OverlaySize = UDim2.new(1, 0, 1, a1),
                OverlayPosition = UDim2.new(0, 0, 0, -a1),
            }
            v1[ViewType.Compact] = {
                ContainerSize = UDim2.new(1, 0, 1, -a1),
                ContainerAnchorPoint = Vector2.new(0, 0),
                ContainerPosition = UDim2.new(0, 0, 0, a1 + u2.Padding.Small),
                OverlaySize = UDim2.new(1, 0, 1, a1),
                OverlayPosition = UDim2.new(0, 0, 0, -a1),
            }

            return v1
        end,
        v1
    ))[useSelector(selectView, tutils.deepEqual)]
        or {}

    return v1
end