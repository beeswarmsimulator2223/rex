-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentsHeader.ImmersiveHeaderChrome
-- Decompile time: 3.86 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local Constants = require(Moments.Constants)
local useChromeRatio = require(Moments.Hooks.useChromeRatio)
local FFlagMomentsImmersiveHeaderFadeOut = require(Moments.Flags.FFlagMomentsImmersiveHeaderFadeOut)

return function(a1)
    -- Line: 21
    -- upvalues: useChromeRatio (val), FFlagMomentsImmersiveHeaderFadeOut (val), React (val), Constants (val)
    -- upvalues: View (val)
    -- types: a1: table
    local u2 = useChromeRatio()
    local u3 = FFlagMomentsImmersiveHeaderFadeOut
    local v1, u10 = React.useState(function() -- Line: 29; upvalues: u3 (val), u2 (val)
        return u3 and (u2:getValue()) < 1
    end)
    local v2 = {u2, u3}

    React.useEffect(
        function() -- Line: 35; upvalues: u3 (val), u10 (val), u2 (val), React (upval)
            if not u3 then
                return
            end

            local u8 = u2:getValue() < 1
            u10(function(a1) -- Line: 42; upvalues: u8 (val); types: a1: boolean
                if a1 == u8 then
                    return a1
                end

                return u8
            end)

            return React.__subscribeToBinding(
                u2,
                function(a1) -- Line: 40; upvalues: u10 (upval); types: a1: number
                    local u3 = a1 < 1
                    u10(function(a1) -- Line: 42; upvalues: u3 (val); types: a1: boolean
                        if a1 == u3 then
                            return a1
                        end

                        return u3
                    end)
                end
            )
        end,
        v2
    )

    local v3, u22 = React.useBinding(0)
    v2 = React.useCallback(
        function(a1) -- Line: 55; upvalues: u22 (val); types: a1: userdata
            u22(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v4 = React.joinBindings({ratio = u2, height = v3}):map(function(a1) -- Line: 62; types: a1: table
        return UDim2.new(0, 0, 0, (a1.ratio - 1) * a1.height)
    end)
    local v5 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = a1.layoutOrder,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Interactable = u2:map(function(a1) -- Line: 72; types: a1: number
            return a1 > 0.01
        end),
        ZIndex = Constants.DisplayOrder.FeedTopBar,
        [React.Tag] = "data-testid=--moments-immersive-header-chrome",
    }

    if not FFlagMomentsImmersiveHeaderFadeOut then
        v5.Position = v4
        v5[React.Change.AbsoluteSize] = v2
    end

    local v6 = "Frame"

    if u3 and v1 then
        v6 = "CanvasGroup"
        v5.GroupTransparency = u2:map(function(a1) -- Line: 88; types: a1: number
            return 1 - a1
        end)
    end

    return React.createElement(
        v6,
        v5,
        {
            Header = React.createElement(
                View,
                {tag = "size-full-0 auto-y"},
                a1.children
            ),
        }
    )
end