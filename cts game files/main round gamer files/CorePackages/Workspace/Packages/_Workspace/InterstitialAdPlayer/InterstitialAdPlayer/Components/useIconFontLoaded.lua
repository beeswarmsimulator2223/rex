-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.Components.useIconFontLoaded
-- Decompile time: 3.75 ms

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local FFlagLuaAppInterstitialAdBadgeAfterFonts = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdBadgeAfterFonts)
local u16 = {
    Enum.FontWeight.Regular,
    Enum.FontWeight.Medium,
    Enum.FontWeight.Bold,
}

return function(a1)
    -- Line: 19
    -- upvalues: React (val), BuilderIcons (val), FFlagLuaAppInterstitialAdBadgeAfterFonts (val), u16 (val)
    -- types: a1: function
    local v1, u5 = React.useState(false)
    local v2 = {a1}

    React.useEffect(
        function()
            -- Line: 21
            -- upvalues: BuilderIcons (upval), FFlagLuaAppInterstitialAdBadgeAfterFonts (upval), u16 (upval), u5 (val)
            -- upvalues: a1 (val)
            local TextLabel_2
            local u0 = {}

            for i, j in BuilderIcons.IconVariant do
                TextLabel_2 = Instance.new("TextLabel")
                TextLabel_2.FontFace = BuilderIcons.Font[j]
                TextLabel_2.Text = "x"

                table.insert(u0, TextLabel_2)
            end

            if FFlagLuaAppInterstitialAdBadgeAfterFonts then
                local TextLabel

                for k, n in u16 do
                    TextLabel = Instance.new("TextLabel")
                    TextLabel.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", n)
                    TextLabel.Text = "x"

                    table.insert(u0, TextLabel)
                end
            end

            local u37 = true
            task.spawn(function() -- Line: 43; upvalues: a1 (upval), u0 (val), u37 (ref), u5 (upval)
                pcall(a1, u0)

                for i, j in u0 do
                    j:Destroy()
                end

                if u37 then
                    u5(true)
                end
            end)

            local u46 = task.delay(
                2,
                function() -- Line: 38; upvalues: u37 (ref), u5 (upval)
                    if u37 then
                        u5(true)
                    end
                end
            )

            return function() -- Line: 52; upvalues: u37 (ref), u46 (val)
                u37 = false
                task.cancel(u46)
            end
        end,
        v2
    )

    return v1
end