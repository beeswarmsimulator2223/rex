-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Identity.useIdentityNameStyle
-- Decompile time: 1.53 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FFlagExpChatIdentityDisplayColor = require(ChatUIPrimitives.Flags.FFlagExpChatIdentityDisplayColor)

require(script.Parent.Parent.Types)

return function(a1) -- Line: 13; upvalues: Foundation (val), React (val), FFlagExpChatIdentityDisplayColor (val)
    local Default = Foundation.Hooks.useTokens().Color.Content.Default
    local v1 = {a1, Default}
    local v2 = React.useMemo(
        function() -- Line: 15; upvalues: a1 (val), Default (val)
            return a1:map(function(a1) -- Line: 16; upvalues: Default (upval)
                if a1 and a1.displayColor then
                    return {Color3 = a1.displayColor, Transparency = Default.Transparency}
                end

                return Default
            end)
        end,
        v1
    )

    if FFlagExpChatIdentityDisplayColor then
        return v2
    end

    return nil
end