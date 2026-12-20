-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Components.MarkdownViewer
-- Decompile time: 7.05 ms

local Parent = script:FindFirstAncestor("Components").Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Dash = require(Parent_2.Dash)
local Foundation = require(Parent_2.Foundation)
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local MarkdownCore = require(Parent_2.MarkdownCore)
local CommonMarkComplianceParser = require(Parent.Parsers.CommonMarkComplianceParser)
local Flags = require(Parent.Flags)

require(Parent.Types)

local MarkdownRenderer = require(script.MarkdownRenderer)
local loadRecycledInlineLayout = require(Parent.Utils.loadRecycledInlineLayout)
local shouldUseRecycledInlineLayout = require(Parent.Utils.shouldUseRecycledInlineLayout)
local Flags_2 = MarkdownCore.Flags

local function profileParser(a1) -- Line: 70; upvalues: Parent (val); types: a1: string?
    if a1 == "RobloxMarkdown" then
        return require(Parent.Parsers.RobloxMarkdown.RendererParser)
    end

    if a1 == "CommonMark" then
        return require(Parent.Parsers.CommonMark.RendererParser)
    end

    return nil
end

local u47 = false

local function warnAboutCustomRenderers() -- Line: 81; upvalues: u47 (ref)
    if u47 then
        return
    end

    u47 = true
    warn("MarkdownViewer: custom Renderers or AdditionalFeatureRenderers keep this viewer on the old InlineLayout. Return RecycledInlineLayout Elements (context.recycledInlineLayout) from inline renderers and set ForceRecycledInlineLayout = true to migrate, or false to stay on the old InlineLayout without this warning.")
end

return function(a1)
    -- Line: 94
    -- upvalues: useTokens (val), shouldUseRecycledInlineLayout (val), Flags (val), u47 (ref)
    -- upvalues: loadRecycledInlineLayout (val), Flags_2 (val), React (val), Dash (val), MarkdownRenderer (val)
    -- upvalues: Parent (val), CommonMarkComplianceParser (val), View (val), Text (val)
    -- types: a1: table
    local u2 = useTokens()
    local v1, v2 = shouldUseRecycledInlineLayout(a1, Flags)

    if v2 and not u47 then
        u47 = true
        warn("MarkdownViewer: custom Renderers or AdditionalFeatureRenderers keep this viewer on the old InlineLayout. Return RecycledInlineLayout Elements (context.recycledInlineLayout) from inline renderers and set ForceRecycledInlineLayout = true to migrate, or false to stay on the old InlineLayout without this warning.")
    end

    local u16 = if not v1 then nil else loadRecycledInlineLayout()

    if not Flags_2.FFlagMarkdownAssistantParity and not a1.Markdown and not a1.Ast then
        warn("MarkdownViewer requires either a Markdown string or an Ast in props")
        return nil
    end

    local useMemo = React.useMemo
    local v3 = if not Flags_2.FFlagMarkdownAssistantParity then
        {a1.Renderers}
    else
        {a1.Renderers, a1.AdditionalFeatureRenderers}
    local u41 = useMemo(
        function() -- Line: 109; upvalues: Dash (upval), MarkdownRenderer (upval), a1 (val)
            return Dash.join(
                MarkdownRenderer.defaultRenderers,
                a1.Renderers or {},
                a1.AdditionalFeatureRenderers or {}
            )
        end,
        v3
    )
    local u50 = if Flags_2.FFlagMarkdownTables then
        if not a1.IsStreaming then nil else {isStreaming = true}
    else
        if not Flags_2.FFlagMarkdownTagFallbacks then
            nil
        else
            if not a1.IsStreaming then nil else {isStreaming = true}
    v3 = if Flags_2.FFlagMarkdownTables then
        {a1.Markdown, a1.Ast, a1.IsStreaming, a1.ParserProfile}
    else
        if not Flags_2.FFlagMarkdownTagFallbacks then
            {a1.Markdown, a1.Ast, a1.ParserProfile}
        else
            {a1.Markdown, a1.Ast, a1.IsStreaming, a1.ParserProfile}
    local u76, u77 = React.useMemo(
        function()
            -- Line: 130
            -- upvalues: a1 (val), Flags (upval), Parent (upval), u50 (val), CommonMarkComplianceParser (upval)
            local ParserProfile, v1, v2, v3

            if a1.Ast then
                return true, a1.Ast
            end

            if not a1.Markdown then
                return true, nil
            end

            local FFlagMarkdownDefaultRobloxProfile = Flags.FFlagMarkdownDefaultRobloxProfile

            if Flags.FFlagMarkdownUseRobloxProfileParser then
                ParserProfile = a1.ParserProfile
                    or (if not FFlagMarkdownDefaultRobloxProfile then nil else "RobloxMarkdown")
                v1 = if ParserProfile ~= "RobloxMarkdown" then
                    if ParserProfile ~= "CommonMark" then
                        nil
                    else
                        require(Parent.Parsers.CommonMark.RendererParser)
                else
                    require(Parent.Parsers.RobloxMarkdown.RendererParser)
            elseif not FFlagMarkdownDefaultRobloxProfile then
                v1 = nil
            else
                ParserProfile = a1.ParserProfile
                    or (if not FFlagMarkdownDefaultRobloxProfile then nil else "RobloxMarkdown")
                v1 = if ParserProfile ~= "RobloxMarkdown" then
                    if ParserProfile ~= "CommonMark" then
                        nil
                    else
                        require(Parent.Parsers.CommonMark.RendererParser)
                else
                    require(Parent.Parsers.RobloxMarkdown.RendererParser)
            end

            if v1 == nil then
                v2, v3 = CommonMarkComplianceParser.safeParse(a1.Markdown, u50)
            else
                v2, v3 = v1.safeParse(a1.Markdown, u50)
            end

            local v4 = v2
            local v5 = v3

            if not v4 then
                if a1.OnError then
                    a1.OnError(v5)
                    return v4, v5
                end

                warn("MarkdownViewer: Error parsing markdown.", v5)
            end

            return v4, v5
        end,
        v3
    )
    local useMemo_3 = React.useMemo
    local v4 = if not Flags_2.FFlagMarkdownAssistantParity then
        {
            u76,
            u77,
            a1.LinkCallback,
            a1.MarkdownRendererProps,
            a1.ColorScheme,
            u41,
            u16,
        }
    else
        {
            u76,
            u77,
            a1.LinkCallback,
            a1.MarkdownRendererProps,
            a1.ColorScheme,
            u41,
            u2,
            u16,
        }
    local v5 = useMemo_3(
        function()
            -- Line: 160
            -- upvalues: u76 (val), MarkdownRenderer (upval), u77 (val), u41 (val), a1 (val), u2 (val), u16 (val)
            if not u76 then
                return nil
            end

            return MarkdownRenderer.render(
                u77,
                {
                    userRenderers = u41,
                    linkCallback = a1.LinkCallback,
                    markdownRendererProps = a1.MarkdownRendererProps,
                    colorScheme = a1.ColorScheme,
                    tokens = u2,
                    recycledInlineLayout = u16,
                }
            )
        end,
        v4
    )

    if Flags_2.FFlagMarkdownAssistantParity and not a1.Markdown and not a1.Ast then
        warn("MarkdownViewer requires either a Markdown string or an Ast in props")
        return nil
    end

    if u76 then
        return React.createElement(
            View,
            Dash.join(
                {
                    tag = "col size-full-0 auto-y",
                    BorderSizePixel = 0,
                    backgroundStyle = {Transparency = 1},
                },
                a1.WrapperProps or {}
            ),
            if not u16 then v5 else React.createElement(u16.RecyclingScope, nil, v5)
        )
    end

    return a1.Fallback
        or React.createElement(
            View,
            Dash.join(
                {tag = "size-full-0 auto-y", backgroundStyle = {Transparency = 1}},
                a1.WrapperProps or {}
            ),
            React.createElement(
                Text,
                {Text = "Failed to parse the provided markdown"}
            )
        )
end