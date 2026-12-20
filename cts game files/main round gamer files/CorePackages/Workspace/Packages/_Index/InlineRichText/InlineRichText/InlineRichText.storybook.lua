-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText["InlineRichText.storybook"]
-- Decompile time: 0.89 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent

;(require(Parent.UIBlox)).init((require(Parent.Dev.RobloxAppUIBloxConfig)))

local Roact = require(Parent.Dev.Roact)
local Cryo = require(Parent.Cryo)
local MockProviders = require(InlineRichText.MockProviders)
local u26 = {
    Default = {themeName = "Light", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}

return {
    roact = Roact,
    mapStory = function(a1) -- Line: 35; upvalues: u26 (val), Roact (val), MockProviders (val), Cryo (val)
        return function(a1_2)
            -- Line: 36
            -- upvalues: u26 (upval), Roact (upval), MockProviders (upval), a1 (val), Cryo (upval)
            return Roact.createElement(
                MockProviders,
                {
                    themeName = (a1_2 and u26[a1_2.theme] or u26.Default).themeName,
                },
                {
                    story = Roact.createElement(
                        a1,
                        Cryo.Dictionary.union(
                            a1_2 and a1_2.definition and a1_2.definition.props or {},
                            a1_2
                        )
                    ),
                }
            )
        end
    end,
}