-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Toolkit
-- Decompile time: 2.24 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Parent = RecycledInlineLayout.Parent
local ViewRecyclerReact = require(Parent.ViewRecyclerReact)
local MergedText = require(RecycledInlineLayout.Leaves.MergedText)
local RichText = require(RecycledInlineLayout.Utils.RichText)
local SplitText = require(RecycledInlineLayout.Utils.SplitText)
local TextBase = require(RecycledInlineLayout.Leaves.TextBase)
local TextView = require(RecycledInlineLayout.Leaves.TextView)

require(RecycledInlineLayout.Types)

local defineDecoration = require(RecycledInlineLayout.Definitions.defineDecoration)

return {
    defineLeaf = require(RecycledInlineLayout.Definitions.defineLeaf),
    defineSpan = require(RecycledInlineLayout.Definitions.defineSpan),
    defineDecoration = defineDecoration,
    useReportedSize = require(RecycledInlineLayout.Hooks.useReportedSize),
    useReportedFrameSize = require(RecycledInlineLayout.Hooks.useReportedFrameSize),
    TextLeaf = {
        View = TextView,
        label = MergedText.definition,
        createMerge = TextBase.createMerge,
        measure = TextBase.measure,
        measureFoundationText = TextBase.measureFoundationText,
        withFoundationPadding = TextBase.withFoundationPadding,
        split = TextBase.split,
        trimStart = TextBase.trimStart,
        trimEnd = TextBase.trimEnd,
        styleProps = TextBase.styleProps,
        foundationProps = TextBase.foundationProps,
        useLineHeight = TextBase.useLineHeight,
    },
    RichText = RichText,
    SplitText = SplitText,
    Utils = {
        getFontFace = require(RecycledInlineLayout.Utils.getFontFace),
        measureText = require(RecycledInlineLayout.Measure.measureText),
        useTestId = require(RecycledInlineLayout.Utils.useTestId),
        deepEqual = require(RecycledInlineLayout.Utils.deepEqual),
        useRecyclingAssignment = ViewRecyclerReact.useRecyclingAssignment,
    },
}