-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.AbstractVisitor
-- Decompile time: 4.79 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.node.BlockQuote)
require(CommonMark.node.BulletList)
require(CommonMark.node.Code)
require(CommonMark.node.CustomBlock)
require(CommonMark.node.CustomNode)
require(CommonMark.node.Document)
require(CommonMark.node.Emphasis)
require(CommonMark.node.FencedCodeBlock)
require(CommonMark.node.HardLineBreak)
require(CommonMark.node.Heading)
require(CommonMark.node.HtmlBlock)
require(CommonMark.node.HtmlInline)
require(CommonMark.node.Image)
require(CommonMark.node.IndentedCodeBlock)
require(CommonMark.node.Link)
require(CommonMark.node.LinkReferenceDefinition)
require(CommonMark.node.ListItem)
require(CommonMark.node.Node)
require(CommonMark.node.OrderedList)
require(CommonMark.node.Paragraph)
require(CommonMark.node.SoftLineBreak)
require(CommonMark.node.StrongEmphasis)
require(CommonMark.node.Text)
require(CommonMark.node.ThematicBreak)

local v1 = {}
v1.__index = v1

function v1.visitBlockQuote(a1, a2) -- Line: 90
    a1:visitChildren(a2)
end

function v1.visitBulletList(a1, a2) -- Line: 94
    a1:visitChildren(a2)
end

function v1.visitCode(a1, a2) -- Line: 98
    a1:visitChildren(a2)
end

function v1.visitDocument(a1, a2) -- Line: 102
    a1:visitChildren(a2)
end

function v1.visitEmphasis(a1, a2) -- Line: 106
    a1:visitChildren(a2)
end

function v1.visitFencedCodeBlock(a1, a2) -- Line: 110
    a1:visitChildren(a2)
end

function v1.visitHardLineBreak(a1, a2) -- Line: 114
    a1:visitChildren(a2)
end

function v1.visitHeading(a1, a2) -- Line: 118
    a1:visitChildren(a2)
end

function v1.visitThematicBreak(a1, a2) -- Line: 122
    a1:visitChildren(a2)
end

function v1.visitHtmlInline(a1, a2) -- Line: 126
    a1:visitChildren(a2)
end

function v1.visitHtmlBlock(a1, a2) -- Line: 130
    a1:visitChildren(a2)
end

function v1.visitImage(a1, a2) -- Line: 134
    a1:visitChildren(a2)
end

function v1.visitIndentedCodeBlock(a1, a2) -- Line: 138
    a1:visitChildren(a2)
end

function v1.visitLink(a1, a2) -- Line: 142
    a1:visitChildren(a2)
end

function v1.visitListItem(a1, a2) -- Line: 146
    a1:visitChildren(a2)
end

function v1.visitOrderedList(a1, a2) -- Line: 150
    a1:visitChildren(a2)
end

function v1.visitParagraph(a1, a2) -- Line: 154
    a1:visitChildren(a2)
end

function v1.visitSoftLineBreak(a1, a2) -- Line: 158
    a1:visitChildren(a2)
end

function v1.visitStrongEmphasis(a1, a2) -- Line: 162
    a1:visitChildren(a2)
end

function v1.visitText(a1, a2) -- Line: 166
    a1:visitChildren(a2)
end

function v1.visitLinkReferenceDefinition(a1, a2) -- Line: 170
    a1:visitChildren(a2)
end

function v1.visitCustomBlock(a1, a2) -- Line: 177
    a1:visitChildren(a2)
end

function v1.visitCustomNode(a1, a2) -- Line: 181
    a1:visitChildren(a2)
end

function v1.visitChildren(a1, a2) -- Line: 191
    local v1
    local v2 = a2:getFirstChild()

    while v2 ~= nil do
        v1 = v2:getNext()
        v2:accept(a1)

        v2 = v1
    end
end

return v1