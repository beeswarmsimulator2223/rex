-- Script path: game:GetService("CorePackages").Packages._Index.InlineLayout.InlineLayout["InlineLayout.storybook"]
-- Decompile time: 0.48 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent

return {
    name = "InlineLayout",
    exclude = {"_Index"},
    storyRoots = {Parent_2},
    mapStory = (require(Parent.MarkdownCore)).StoryMiddleware,
    roact = require(Parent.Dev.Roact),
}