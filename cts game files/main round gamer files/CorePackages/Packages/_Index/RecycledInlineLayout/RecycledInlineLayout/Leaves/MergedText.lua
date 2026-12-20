-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Leaves.MergedText
-- Decompile time: 1.96 ms

local v1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local TextBase = require(RecycledInlineLayout.Leaves.TextBase)
local TextView = require(RecycledInlineLayout.Leaves.TextView)

require(RecycledInlineLayout.Types)

local defineLeaf = require(RecycledInlineLayout.Definitions.defineLeaf)
local getFontFace = require(RecycledInlineLayout.Utils.getFontFace)
_, v1 = defineLeaf({
    name = "MergedText",
    view = TextView,
    pool = TextView,
    props = {
        Markup = {layout = "none", delivery = "binding"},
        fontStyle = {layout = "none", delivery = "binding"},
        textStyle = {layout = "none", delivery = "binding"},
        strokeStyle = {layout = "none", delivery = "binding"},
        strokeThickness = {layout = "none", delivery = "binding"},
    },
    measure = function(a1, a2) -- Line: 25; upvalues: TextBase (val), getFontFace (val)
        return TextBase.withFoundationPadding(a2.measureText(a1.Markup or "", getFontFace(a1.fontStyle), if not a1.fontStyle then 16 else if not a1.fontStyle.FontSize then 16 else a1.fontStyle.FontSize, true), a1.fontStyle, a2)
    end,
})

return {definition = v1}