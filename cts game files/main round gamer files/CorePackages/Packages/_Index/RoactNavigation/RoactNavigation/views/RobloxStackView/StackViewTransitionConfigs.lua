-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.views.RobloxStackView.StackViewTransitionConfigs
-- Decompile time: 1.73 ms

local Parent_4 = script.Parent
local Parent_3 = Parent_4.Parent.Parent.Parent
local Object = (require(Parent_3.LuauPolyfill)).Object
local StackViewInterpolator = require(Parent_4.StackViewInterpolator)
local StackPresentationStyle = require(Parent_4.StackPresentationStyle)
local v1 = {frequency = 3, dampingRatio = 1}
local u16 = {transitionSpec = v1, screenInterpolator = StackViewInterpolator.forHorizontal}
local u18 = {transitionSpec = v1, screenInterpolator = StackViewInterpolator.forVertical}
local u20 = {transitionSpec = v1, screenInterpolator = StackViewInterpolator.forFade}

return {
    getDefaultTransitionConfig = function(a1, a2, a3) -- Line: 31; upvalues: StackPresentationStyle (val), u18 (val), u20 (val), u16 (val)
        if a3 == StackPresentationStyle.Modal then
            return u18
        end

        if a3 == StackPresentationStyle.Overlay then
            return u20
        end

        return u16
    end,
    getTransitionConfig = function(a1, a2, a3, a4)
        -- Line: 41
        -- upvalues: StackPresentationStyle (val), u18 (val), u20 (val), u16 (val), Object (val)
        local v1 = if a4 ~= StackPresentationStyle.Modal then
            if a4 ~= StackPresentationStyle.Overlay then u16 else u20
        else
            u18

        if a1 then
            return Object.assign(table.clone(v1), a1(a2, a3, a4))
        end

        return v1
    end,
    SlideFromRight = u16,
    ModalSlideFromBottom = u18,
    FadeInPlace = u20,
}