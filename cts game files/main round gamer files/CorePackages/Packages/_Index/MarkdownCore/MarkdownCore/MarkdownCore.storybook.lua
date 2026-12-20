-- Script path: game:GetService("CorePackages").Packages._Index.MarkdownCore.MarkdownCore["MarkdownCore.storybook"]
-- Decompile time: 0.40 ms

local Parent = script.Parent
return {
    name = "MarkdownCore",
    exclude = {"_Index"},
    storyRoots = {Parent},
    mapStory = require(Parent.StoryMiddleware),
    roact = require(Parent.Parent.Dev.Roact),
}