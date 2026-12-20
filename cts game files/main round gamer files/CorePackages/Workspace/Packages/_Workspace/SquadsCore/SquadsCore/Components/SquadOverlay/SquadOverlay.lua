-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadOverlay.SquadOverlay
-- Decompile time: 5.89 ms

local Parent = script:FindFirstAncestor("SquadsCore").Parent
local Cryo = require(Parent.Cryo)
local SquadPrompt = require(script.Parent.SquadPrompt)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useSelector = (require(Parent.RoactUtils)).Hooks.RoactRodux.useSelector
local useTokens = Foundation.Hooks.useTokens

function SquadOverlay()
    -- Line: 17
    -- upvalues: useTokens (val), React (val), useSelector (val), SquadPrompt (val), Cryo (val)
    local v1 = useTokens()
    local v2, u9 = React.useState(Vector2.new(0, 0))
    local v3 = useSelector(function(a1) -- Line: 21
        return a1.Squad.SquadPrompt.arguments
    end)
    local createElement = React.createElement
    local v4 = {
        Enabled = true,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = 12,
    }

    v4[React.Change.AbsoluteSize] = function(a1) -- Line: 30; upvalues: u9 (val)
        u9(a1.AbsoluteSize)
    end

    return createElement(
        "ScreenGui",
        v4,
        {
            Overlay = React.createElement(
                "TextButton",
                {
                    AutoButtonColor = false,
                    BorderSizePixel = 0,
                    Text = "",
                    BackgroundColor3 = v1.Color.Extended.Black.Black_70.Color3,
                    BackgroundTransparency = v1.Color.Extended.Black.Black_70.Transparency,
                    Size = UDim2.new(1, 0, 1, 0),
                }
            ),
            SquadPrompt = React.createElement(
                SquadPrompt,
                Cryo.Dictionary.join(
                    v3,
                    {screenSize = v2}
                )
            ),
        }
    )
end

return SquadOverlay