-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.MomentOverlayInsetContext
-- Decompile time: 1.69 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)
local u15 = React.createContext(0)
local u19 = if not FFlagMomentsHideNavBarOnScroll then nil else React.createContext(nil)

return {
    Context = u15,
    RatioContext = u19,
    useMomentOverlayInset = function() -- Line: 32; upvalues: React (val), u15 (val)
        return React.useContext(u15)
    end,
    useMomentOverlayInsetRatio = function() -- Line: 36; upvalues: u19 (val), React (val)
        if u19 == nil then
            return nil
        end

        return React.useContext(u19)
    end,
    mapSlidingInsetPadding = function(a1, a2, a3) -- Line: 45; types: a2: number, a3: number
        return a1:map(function(a1) -- Line: 46; upvalues: a3 (val), a2 (val); types: a1: number
            return UDim.new(0, a3 + math.round(a2 * a1))
        end)
    end,
}