-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppNavBar.AppNavBar.Components.BottomBarInsetBackground
-- Decompile time: 3.22 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local VisibilityControl = require(Parent_2.VisibilityControl)
local getScrollAwayEnabled = require(Parent_2.getScrollAwayEnabled)
local useTokens = Foundation.Hooks.useTokens

return React.memo(function(a1)
    -- Line: 19
    -- upvalues: useTokens (val), React (val), getScrollAwayEnabled (val), VisibilityControl (val)
    -- types: a1: table
    local v1 = useTokens()
    local Color3 = v1.Color.Common.NavigationBar.Color3
    local Transparency = v1.Color.Common.NavigationBar.Transparency
    local Color3_2 = v1.Color.Surface.Surface_0.Color3
    local Transparency_2 = v1.Color.Surface.Surface_0.Transparency
    local v2, u23 = React.useBinding(Color3)
    local v3, u28 = React.useBinding(Transparency)
    local useEffect = React.useEffect
    local v4 = {a1.isVisible, Color3, Transparency, Color3_2, Transparency_2}

    useEffect(
        function()
            -- Line: 29
            -- upvalues: u23 (val), Color3 (val), Color3_2 (val), u28 (val), Transparency (val), Transparency_2 (val)
            -- upvalues: getScrollAwayEnabled (upval), a1 (val), VisibilityControl (upval), React (upval)
            local v1

            if not getScrollAwayEnabled() then
                v1 = 1 - (if not a1.isVisible then 0 else 1)
                u23(Color3:Lerp(Color3_2, v1))
                u28(Transparency + (Transparency_2 - Transparency) * v1)

                return nil
            end

            local v2 = VisibilityControl.getFooterBinding()
            v1 = React.__subscribeToBinding(
                v2,
                function(a1)
                    -- Line: 30
                    -- upvalues: u23 (upval), Color3 (upval), Color3_2 (upval), u28 (upval), Transparency (upval)
                    -- upvalues: Transparency_2 (upval)
                    -- types: a1: number
                    local v1 = 1 - a1
                    u23(Color3:Lerp(Color3_2, v1))
                    u28(Transparency + (Transparency_2 - Transparency) * v1)
                end
            )
            local v3 = 1 - v2:getValue()

            u23(Color3:Lerp(Color3_2, v3))
            u28(Transparency + (Transparency_2 - Transparency) * v3)

            return v1
        end,
        v4
    )

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Active = true,
            ZIndex = 0,
            AnchorPoint = a1.AnchorPoint,
            Position = a1.Position,
            Size = a1.Size,
            BackgroundColor3 = v2,
            BackgroundTransparency = v3,
        }
    )
end)