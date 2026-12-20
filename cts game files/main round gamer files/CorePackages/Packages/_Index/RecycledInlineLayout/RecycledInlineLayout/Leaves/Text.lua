-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Leaves.Text
-- Decompile time: 1.08 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Toolkit = require(RecycledInlineLayout.Toolkit)
local TextLeaf = Toolkit.TextLeaf
local v1, v2 = Toolkit.defineLeaf({
    name = "Text",
    canForceSplit = true,
    view = TextLeaf.View,
    pool = TextLeaf.View,
    props = {
        Text = {layout = "split", delivery = "binding"},
        fontStyle = {layout = "measure", delivery = "binding"},
        SplitBy = {layout = "measure", delivery = "binding"},
        EngineTags = {layout = "measure", delivery = "binding", equals = Toolkit.Utils.deepEqual},
        textStyle = {layout = "none", delivery = "binding"},
        strokeStyle = {layout = "none", delivery = "binding"},
        strokeThickness = {layout = "none", delivery = "binding"},
    },
    measure = TextLeaf.measureFoundationText,
    split = TextLeaf.split,
    trimStart = TextLeaf.trimStart,
    trimEnd = TextLeaf.trimEnd,
    merge = TextLeaf.createMerge(TextLeaf.label),
})

return {Text = v1, definition = v2}