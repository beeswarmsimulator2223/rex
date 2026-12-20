-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown
-- Decompile time: 2.72 ms

local Flags = require(script.Flags)
require(script.Components.MarkdownViewer)
require(script.Enums.NodeType)
require(script.Types)

local lazyMembers = require(script.lazyMembers)

local function profile() -- Line: 58
    return require(script.Parsers.RobloxMarkdown)
end

local v1 = {
    Components = require(script.Components),
    Enums = require(script.Enums),
    Parsers = require(script.Parsers),
    Utils = require(script.Utils),
    toRendererAst = function(a1) -- Line: 64
        return (require(script.Parsers.RobloxMarkdown).toRendererAst(a1))
    end,
    Flags = Flags,
}

lazyMembers(
    v1,
    {
        parse = function() -- Line: 70
            return require(script.Parsers.RobloxMarkdown).parse
        end,
        safeParse = function() -- Line: 73
            return require(script.Parsers.RobloxMarkdown).safeParse
        end,
        parseOptions = function() -- Line: 76
            return require(script.Parsers.RobloxMarkdown).parseOptions
        end,
        createParser = function() -- Line: 79
            return require(script.Adapter.createParser)
        end,
        Adapter = function() -- Line: 82
            return table.freeze({Rules = require(script.Adapter).Rules})
        end,
    }
)

return v1