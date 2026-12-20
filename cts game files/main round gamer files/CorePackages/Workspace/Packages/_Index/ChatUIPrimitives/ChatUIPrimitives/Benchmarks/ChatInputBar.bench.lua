-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Benchmarks["ChatInputBar.bench"]
-- Decompile time: 1.83 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local render = (require(Parent.Dev.ReactTestingLibrary)).render
local BenchmarkUtils = require(Parent.Dev.BenchmarkUtils)
local benchFile = BenchmarkUtils.benchFile
local benchmarkWarm = BenchmarkUtils.benchmarkWarm
local benchmarkInstanceCount = BenchmarkUtils.benchmarkInstanceCount
local u38 = React.createElement(
    Foundation.FoundationProvider,
    nil,
    React.createElement(
        require(ChatUIPrimitives.Components.ChatInputBar.ChatInputBarView),
        {
            canLocalUserChat = true,
            placeholderText = "Write a message",
            onSend = function(a1) -- Line: 25; types: a1: string
            end,
            autocomplete = {emojis = true},
        }
    )
)

benchFile(
    script,
    function() -- Line: 33; upvalues: benchmarkWarm (val), render (val), u38 (val), benchmarkInstanceCount (val)
        benchmarkWarm(
            "Render ChatInputBarView (emoji autocomplete)",
            function() -- Line: 34; upvalues: render (upval), u38 (upval)
                render(u38):unmount()
            end
        )

        benchmarkInstanceCount("Mount ChatInputBarView (emoji autocomplete)", u38)
    end
)