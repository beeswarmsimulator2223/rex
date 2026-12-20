-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiShimmerText
-- Decompile time: 1.37 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)

require(Parent.SduiCompat)

local SduiText = require(script.Parent.SduiText)
local useShimmerText = require(script.Parent.useShimmerText)

return function(a1) -- Line: 19; upvalues: useShimmerText (val), React (val), Cryo (val), SduiText (val)
    local u8 = useShimmerText({
        animationSpeed = a1.animationSpeed,
        children = a1.children,
        gradientOffset = a1.gradientOffset,
        isShimmerEnabled = a1.isShimmerEnabled,
        textStyle = a1.textStyle,
    })
    return React.createElement(
        SduiText,
        React.useMemo(
            function() -- Line: 28; upvalues: Cryo (upval), a1 (val), u8 (val)
                return Cryo.Dictionary.join(
                    a1,
                    {
                        animationSpeed = Cryo.None,
                        children = Cryo.None,
                        gradientOffset = Cryo.None,
                        isShimmerEnabled = Cryo.None,
                        textStyle = u8.textStyle,
                    }
                )
            end,
            {a1, u8.textStyle}
        ),
        u8.children
    )
end