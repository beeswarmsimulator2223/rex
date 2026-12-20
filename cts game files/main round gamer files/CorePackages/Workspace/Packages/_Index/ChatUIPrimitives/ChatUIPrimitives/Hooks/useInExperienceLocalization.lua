-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Hooks.useInExperienceLocalization
-- Decompile time: 1.18 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Localization = require(Parent.InExperienceLocales).Localization
local useRobloxLocale = require(script.Parent.useRobloxLocale)

return function() -- Line: 20; upvalues: useRobloxLocale (val), React (val), Localization (val)
    local u1 = useRobloxLocale()
    return React.useMemo(
        function() -- Line: 22; upvalues: Localization (upval), u1 (val)
            local u3 = Localization.new(u1)
            return function(a1, a2) -- Line: 24; upvalues: u3 (val); types: a1: string, a2: table?
                return u3:Format(a1, a2)
            end
        end,
        {u1}
    )
end