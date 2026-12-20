-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Parser.parseXml
-- Decompile time: 1.39 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
require(InlineRichText.Types)

local Parent = InlineRichText.Parent
local Cryo = require(Parent.Cryo)
local tokenize = require(script.Parent.tokenize)
local buildTree = require(script.Parent.buildTree)
local DefaultParserOptions = require(script.Parent.DefaultParserOptions)

return function(a1, a2)
    -- Line: 10
    -- upvalues: tokenize (val), buildTree (val), Cryo (val), DefaultParserOptions (val)
    -- types: a1: string
    return pcall(function()
        -- Line: 11
        -- upvalues: tokenize (upval), a1 (val), buildTree (upval), Cryo (upval), DefaultParserOptions (upval), a2 (val)
        local v1 = buildTree
        local v2 = (tokenize(a1))
        local v3 = {
            TagConfigurations = Cryo.Dictionary.join(
                DefaultParserOptions.TagConfigurations,
                a2 and a2.TagConfigurations or {}
            ),
        }
        v3.TagAliases = Cryo.Dictionary.join(
            DefaultParserOptions.TagAliases,
            a2 and a2.TagAliases or {}
        )

        return v1(v2, v3)
    end)
end