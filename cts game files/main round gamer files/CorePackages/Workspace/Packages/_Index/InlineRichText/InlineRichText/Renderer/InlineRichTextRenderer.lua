-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Renderer.InlineRichTextRenderer
-- Decompile time: 5.80 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local u13 = (require(InlineRichText.Logger)):new(script.Name)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(InlineRichText.Types)

local InlineLayout = require(Parent.InlineLayout).Components.InlineLayout
local NodeType = require(InlineRichText.Enums.NodeType)
local parseXml = require(InlineRichText.Parser.parseXml)
local processChildren = require(InlineRichText.Renderer.processChildren)
local TextSpanRenderer = require(InlineRichText.Renderer.NodeRenderers.TextSpanRenderer)
local LinkRenderer = require(InlineRichText.Renderer.NodeRenderers.LinkRenderer)
local IconRenderer = require(InlineRichText.Renderer.NodeRenderers.IconRenderer)
local HardbreakRenderer = require(InlineRichText.Renderer.NodeRenderers.HardbreakRenderer)
local useLinkerOnActivated = require(InlineRichText.Linker.useLinkerOnActivated)
local LinkType = require(InlineRichText.Enums.LinkType)
local LinkBehavior = require(InlineRichText.Enums.LinkBehavior)
local getLinkType = require(InlineRichText.Linker.getLinkType)

local function createDefaultRootNode(a1) -- Line: 58; upvalues: NodeType (val); types: a1: string
    return {
        name = "ROOT",
        text = "",
        index = 0,
        type = NodeType.Root,
        children = {
            {
                name = "TEXT",
                text = "",
                index = 1,
                type = NodeType.InlineCustom,
                children = {
                    {
                        name = "PLAINTEXT",
                        index = 2,
                        text = a1,
                        type = NodeType.Plaintext,
                        children = {},
                        attributes = {},
                    },
                },
                attributes = {},
            },
        },
        attributes = {},
    }
end

local u80 = {
    TEXT_SPAN = TextSpanRenderer,
    LINK = LinkRenderer,
    ICON = IconRenderer,
    BREAK = HardbreakRenderer,
}
local u81 = {}
u81[LinkType.Http] = LinkBehavior.Webview
u81[LinkType.LinkingProtocolRegistered] = LinkBehavior.LinkingProtocol
u81[LinkType.Default] = LinkBehavior.ErrorToast
local u88 = {}

function u88.evaluateLinkBehavior(a1, a2) -- Line: 99; upvalues: u81 (val), LinkBehavior (val); types: a1: string
    return u81[a2] or LinkBehavior.ErrorToast
end

return function(a1)
    -- Line: 106
    -- upvalues: React (val), parseXml (val), u13 (val), createDefaultRootNode (val), Foundation (val), Cryo (val)
    -- upvalues: u88 (val), useLinkerOnActivated (val), getLinkType (val), u80 (val), processChildren (val)
    -- upvalues: InlineLayout (val)
    local ast = a1.ast
    local text = a1.text
    local v1 = {text, ast}
    local u9 = React.useMemo(
        function()
            -- Line: 109
            -- upvalues: ast (val), parseXml (upval), text (val), a1 (val), u13 (upval), createDefaultRootNode (upval)
            if ast then
                return ast
            end

            local v1, v2 = parseXml(text, a1.parserOptions)

            if v1 then
                return v2
            end

            u13:warning((("Error parsing XML input into AST: %*"):format(v2)))

            return (createDefaultRootNode(text))
        end,
        v1
    )
    local u13_2 = Foundation.Hooks.useTokens()
    local Default = u13_2.Color.Content.Default
    local u17 = {
        Font = Enum.Font.BuilderSans,
        FontSize = u13_2.FontSize.FontSize_400,
        LineHeight = u13_2.LineHeight.LineHeight_140,
    }
    local u32 = Cryo.Dictionary.union(
        u88,
        a1.linkerOptions or {}
    )
    local u36 = useLinkerOnActivated({errorToastTextOverride = u32.errorToastText})
    local useCallback = React.useCallback
    local v2 = {u32.onActivatedSubscriber, u36}
    local u43 = useCallback(
        function(a1) -- Line: 134; upvalues: u36 (val), u32 (val), u13 (upval)
            u36(a1)

            if u32.onActivatedSubscriber then
                local success, err = pcall(function() -- Line: 137; upvalues: u32 (upval), a1 (val)
                    u32.onActivatedSubscriber(a1)
                    return true
                end)

                if not success then
                    u13:warning((("Error notifying link activation subscriber: %*"):format((tostring(err)))))
                end
            end
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v3 = {u32.evaluateLinkBehavior}
    local u49 = useCallback_2(
        function(a1) -- Line: 146; upvalues: u32 (val), getLinkType (upval); types: a1: string
            return u32.evaluateLinkBehavior(a1, getLinkType(a1))
        end,
        v3
    )
    local useMemo_2 = React.useMemo
    local v4 = {a1.renderers, a1.nodeProps, a1.textStyle, a1.fontStyle, u43, u49}
    local u64 = useMemo_2(
        function()
            -- Line: 151
            -- upvalues: Cryo (upval), u80 (upval), a1 (val), processChildren (upval), Default (val), u17 (val)
            -- upvalues: u13_2 (val), u43 (val), u49 (val)
            local v1 = {
                inlineCustomRenderers = Cryo.Dictionary.join(
                    u80,
                    a1.renderers or {}
                ),
                processChildren = processChildren,
            }
            local nodeProps = a1.nodeProps or {}
            v1.nodeProps = nodeProps
            v1.styles = {
                textStyle = Cryo.Dictionary.union(
                    Default,
                    a1.textStyle or {}
                ),
                fontStyle = Cryo.Dictionary.union(
                    u17,
                    a1.fontStyle or {}
                ),
            }
            v1.tokens = u13_2
            v1.linker = {onActivated = u43, evaluateLinkBehavior = u49}

            return v1
        end,
        v4
    )

    return React.createElement(
        Foundation.View,
        a1.wrapperProps,
        {
            RichTextRoot = React.createElement(
                InlineLayout,
                {
                    Elements = React.useMemo(
                        function() -- Line: 176; upvalues: processChildren (upval), u9 (val), u64 (val)
                            return processChildren(u9, u64)
                        end,
                        {u9 and u9.children, u64}
                    ),
                    HorizontalAlignment = a1.HorizontalAlignment,
                    VerticalPadding = UDim.new(0, u64.styles.fontStyle.FontSize * (u64.styles.fontStyle.LineHeight - 1) / 2),
                }
            ),
        }
    )
end