-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiRevealText
-- Decompile time: 1.40 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local SduiText = require(script.Parent.SduiText)
local useRevealText = require(script.Parent.useRevealText)

return function(a1) -- Line: 16; upvalues: useRevealText (val), React (val), Cryo (val), SduiText (val)
    local u8 = useRevealText({
        delimiter = a1.delimiter,
        removeDelimiter = a1.removeDelimiter,
        revealInterval = a1.revealInterval,
        richText = a1.richText,
        text = a1.text,
    })
    return React.createElement(
        SduiText,
        (React.useMemo(
            function() -- Line: 24; upvalues: Cryo (upval), a1 (val), u8 (val)
                return Cryo.Dictionary.join(
                    a1,
                    {
                        delimiter = Cryo.None,
                        removeDelimiter = Cryo.None,
                        revealInterval = Cryo.None,
                        text = u8,
                    }
                )
            end,
            {a1, u8}
        ))
    )
end