-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.CommonMarkComplianceParser
-- Decompile time: 1.71 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent
local Dash = require(Parent.Dash)
local BuildTree = require(script.BuildTree)
local PostProcessTree = require(script.PostProcessTree)
local Tokenize = require(script.Tokenize)

require(Markdown.Types)

local UnindentTags = require(script.Parent.UnindentTags)
local IndexTree = require(script.Parent.IndexTree)
local DefaultParserOptions = require(script.Parent.DefaultParserOptions)
local u39 = {}

function u39.safeParse(a1, a2) -- Line: 19; upvalues: u39 (val); types: a1: string
    local success, result = xpcall(
        function() -- Line: 20; upvalues: u39 (upval), a1 (val), a2 (val)
            return u39.parse(a1, a2)
        end,
        function(a1) -- Line: 22
            return (("%*\n%*"):format(a1, (debug.traceback())))
        end
    )
    return success, result
end

function u39.parse(a1, a2)
    -- Line: 28
    -- upvalues: Dash (val), DefaultParserOptions (val), UnindentTags (val), Tokenize (val), BuildTree (val)
    -- upvalues: PostProcessTree (val), IndexTree (val)
    -- types: a1: string
    local v1 = Dash.joinDeep(
        DefaultParserOptions,
        a2 or {}
    )
    local v2 = BuildTree(Tokenize(UnindentTags(a1), v1), v1)
    v2.children = PostProcessTree(v2, v1)

    return IndexTree(v2)
end

return u39