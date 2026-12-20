-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Adapter
-- Decompile time: 1.02 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent

require(script.AdapterTypes)
require(Parent.CommonMark)

local DefaultRules = require(script.DefaultRules)
local Engine = require(script.Engine)
local Registry = require(script.Registry)
local Rules = require(script.Rules)

require(Markdown.Types)

return {
    Rules = Rules,
    build = function(a1) -- Line: 71; upvalues: Registry (val), DefaultRules (val), Engine (val); types: a1: table?
        local u10 = Registry.build(
            DefaultRules.register,
            a1 or {}
        )
        return table.freeze({
            toRendererAst = function(a1, a2) -- Line: 74; upvalues: Engine (upval), u10 (val)
                return Engine.adapt(u10, a1, a2)
            end,
        })
    end,
}