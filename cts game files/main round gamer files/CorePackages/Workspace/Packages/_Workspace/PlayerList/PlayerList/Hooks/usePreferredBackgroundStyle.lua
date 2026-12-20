-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Hooks.usePreferredBackgroundStyle
-- Decompile time: 1.98 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local usePreferences = require(Parent.Foundation).Hooks.usePreferences
local usePreferredTransparencyBinding = require(Parent_2.Hooks.usePreferredTransparencyBinding)
local FFlagPlayerListContrastingTeamText = require(Parent_2.Flags.FFlagPlayerListContrastingTeamText)

return function(a1)
    -- Line: 24
    -- upvalues: FFlagPlayerListContrastingTeamText (val), usePreferences (val), React (val)
    -- upvalues: usePreferredTransparencyBinding (val)
    -- types: a1: table
    local Color3 = a1.Color3
    local Transparency = a1.Transparency

    if not FFlagPlayerListContrastingTeamText then
        local u21 = usePreferredTransparencyBinding()
        return React.useMemo(
            function() -- Line: 43; upvalues: u21 (val), Color3 (val), Transparency (val)
                return u21:map(function(a1)
                    -- Line: 44
                    -- upvalues: Color3 (upval), Transparency (upval)
                    -- types: a1: number
                    return {Color3 = Color3, Transparency = Transparency * a1}
                end)
            end,
            {u21, Color3, Transparency}
        )
    end

    local v1 = usePreferences()
    local preferredTransparency = if v1.preferredTransparency == nil then
        1
    else
        v1.preferredTransparency

    return React.useMemo(
        function() -- Line: 33; upvalues: React (upval), Color3 (val), Transparency (val), preferredTransparency (val)
            return React.createBinding({Color3 = Color3, Transparency = Transparency * preferredTransparency})
        end,
        {Color3, Transparency, preferredTransparency}
    )
end