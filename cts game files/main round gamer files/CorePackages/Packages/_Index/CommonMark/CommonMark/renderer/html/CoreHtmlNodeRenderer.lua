-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.renderer.html.CoreHtmlNodeRenderer
-- Decompile time: 12.50 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractVisitor = require(CommonMark.node.AbstractVisitor)

require(CommonMark.renderer.html.HtmlNodeRendererContext)
require(CommonMark.renderer.html.HtmlWriter)

local LinkedHashMap = require(CommonMark.internal.port.LinkedHashMap)
require(CommonMark.node.Nodes)

local find = string.find
local sub = string.sub
local v1 = {__index = AbstractVisitor}
local u33 = setmetatable(
    {},
    v1
)
u33.__index = u33

function u33.new() -- Line: 52; upvalues: u33 (val)
    return (setmetatable(
        {_n = 0, _sb = {}},
        u33
    ))
end

function u33:getAltText() -- Line: 56
    return table.concat(self._sb)
end

local function orNull(a1) -- Line: 61; types: a1: string?
    if a1 ~= nil then
        return a1
    end

    return "null"
end

function u33.visitText(a1, a2) -- Line: 65
    a1._n = a1._n + 1
    local _sb = a1._sb
    local _n = a1._n
    local literal = a2.literal
    _sb[_n] = if literal == nil then "null" else literal
end

function u33.visitCode(a1, a2) -- Line: 70
    a1._n = a1._n + 1
    local _sb = a1._sb
    local _n = a1._n
    local literal = a2.literal
    _sb[_n] = if literal == nil then "null" else literal
end

function u33.visitSoftLineBreak(a1, a2) -- Line: 75
    a1._n = a1._n + 1
    a1._sb[a1._n] = "\n"
end

function u33.visitHardLineBreak(a1, a2) -- Line: 80
    a1._n = a1._n + 1
    a1._sb[a1._n] = "\n"
end

local v2 = {__index = AbstractVisitor}
local u44 = setmetatable(
    {},
    v2
)
u44.__index = u44

function u44.new(a1) -- Line: 120; upvalues: u44 (val)
    return (setmetatable(
        {context = a1, _html = a1:getWriter()},
        u44
    ))
end

local u68 = table.freeze({
    "Document",
    "Heading",
    "Paragraph",
    "BlockQuote",
    "BulletList",
    "FencedCodeBlock",
    "HtmlBlock",
    "ThematicBreak",
    "IndentedCodeBlock",
    "Link",
    "ListItem",
    "OrderedList",
    "Image",
    "Emphasis",
    "StrongEmphasis",
    "Text",
    "Code",
    "HtmlInline",
    "SoftLineBreak",
    "HardLineBreak",
})

function u44.getNodeTypes(a1) -- Line: 148; upvalues: u68 (val)
    return u68
end

function u44.render(a1, a2) -- Line: 152
    a2:accept(a1)
end

function u44.visitDocument(a1, a2) -- Line: 156
    a1:visitChildren(a2)
end

function u44.visitHeading(a1, a2) -- Line: 161
    local v1 = ("h%*"):format(a2.level)
    a1._html:line()
    a1._html:tag(v1, (a1:getAttrs(a2, v1)))
    a1:visitChildren(a2)
    a1._html:tag("/" .. v1)
    a1._html:line()
end

function u44.visitParagraph(a1, a2) -- Line: 170
    local v1 = a2:getParent()
    local v2 = a1:isInTightList(a2)

    if not v2 then
        v2 = a1.context:shouldOmitSingleParagraphP()

        if v2 then
            v2 = false

            if v1 ~= nil then
                v2 = false

                if v1.kind == "Document" then
                    v2 = false

                    if a2:getPrevious() == nil then
                        v2 = a2:getNext() == nil
                    end
                end
            end
        end
    end

    if not v2 then
        a1._html:line()
        a1._html:tag("p", (a1:getAttrs(a2, "p")))
    end

    a1:visitChildren(a2)

    if not v2 then
        a1._html:tag("/p")
        a1._html:line()
    end
end

function u44.visitBlockQuote(a1, a2) -- Line: 191
    a1._html:line()
    a1._html:tag("blockquote", (a1:getAttrs(a2, "blockquote")))
    a1._html:line()
    a1:visitChildren(a2)
    a1._html:line()
    a1._html:tag("/blockquote")
    a1._html:line()
end

function u44.visitBulletList(a1, a2) -- Line: 201
    a1:renderListBlock(a2, "ul", (a1:getAttrs(a2, "ul")))
end

function u44.visitFencedCodeBlock(a1, a2) -- Line: 205; upvalues: LinkedHashMap (val), find (val), sub (val)
    local literal = a2.literal
    local v1 = LinkedHashMap.new()
    local info = a2.info

    if info ~= nil and info ~= "" then
        local v2 = (find(info, " ", 1, true) or 0) - 1
        v1:put("class", "language-" .. (if v2 ~= -1 then sub(info, 1, v2) else info))
    end

    a1:renderCodeBlock(literal, a2, v1)
end

function u44.visitHtmlBlock(a1, a2) -- Line: 222
    a1._html:line()

    if not a1.context:shouldEscapeHtml() then
        a1._html:raw(a2.literal)
    else
        a1._html:tag("p", (a1:getAttrs(a2, "p")))
        a1._html:text(a2.literal)
        a1._html:tag("/p")
    end

    a1._html:line()
end

function u44.visitThematicBreak(a1, a2) -- Line: 234
    a1._html:line()
    a1._html:tag("hr", a1:getAttrs(a2, "hr"), true)
    a1._html:line()
end

function u44.visitIndentedCodeBlock(a1, a2) -- Line: 240; upvalues: LinkedHashMap (val)
    a1:renderCodeBlock(a2.literal, a2, (LinkedHashMap.of()))
end

function u44.visitLink(a1, a2) -- Line: 244; upvalues: LinkedHashMap (val)
    local v1 = LinkedHashMap.new()
    local destination = a2.destination

    if a1.context:shouldSanitizeUrls() then
        destination = a1.context:urlSanitizer():sanitizeLinkUrl(destination)
        v1:put("rel", "nofollow")
    end

    v1:put("href", (a1.context:encodeUrl(destination)))

    if a2.title ~= nil then
        v1:put("title", a2.title)
    end

    a1._html:tag("a", (a1:getAttrs(a2, "a", v1)))
    a1:visitChildren(a2)
    a1._html:tag("/a")
end

function u44.visitListItem(a1, a2) -- Line: 263
    a1._html:tag("li", (a1:getAttrs(a2, "li")))
    a1:visitChildren(a2)
    a1._html:tag("/li")
    a1._html:line()
end

function u44.visitOrderedList(a1, a2) -- Line: 270; upvalues: LinkedHashMap (val)
    local markerStartNumber = if a2.markerStartNumber == nil then 1 else a2.markerStartNumber
    local v1 = LinkedHashMap.new()

    if markerStartNumber ~= 1 then
        v1:put("start", (tostring(markerStartNumber)))
    end

    a1:renderListBlock(a2, "ol", (a1:getAttrs(a2, "ol", v1)))
end

function u44.visitImage(a1, a2) -- Line: 279; upvalues: u33 (val), LinkedHashMap (val)
    local destination = a2.destination
    local v1 = u33.new()

    a2:accept(v1)

    local v2 = v1:getAltText()
    local v3 = LinkedHashMap.new()

    if a1.context:shouldSanitizeUrls() then
        destination = a1.context:urlSanitizer():sanitizeImageUrl(destination)
    end

    v3:put("src", (a1.context:encodeUrl(destination)))
    v3:put("alt", v2)

    if a2.title ~= nil then
        v3:put("title", a2.title)
    end

    a1._html:tag("img", a1:getAttrs(a2, "img", v3), true)
end

function u44.visitEmphasis(a1, a2) -- Line: 300
    a1._html:tag("em", (a1:getAttrs(a2, "em")))
    a1:visitChildren(a2)
    a1._html:tag("/em")
end

function u44.visitStrongEmphasis(a1, a2) -- Line: 306
    a1._html:tag("strong", (a1:getAttrs(a2, "strong")))
    a1:visitChildren(a2)
    a1._html:tag("/strong")
end

function u44.visitText(a1, a2) -- Line: 312
    a1._html:text(a2.literal)
end

function u44.visitCode(a1, a2) -- Line: 316
    a1._html:tag("code", (a1:getAttrs(a2, "code")))
    a1._html:text(a2.literal)
    a1._html:tag("/code")
end

function u44.visitHtmlInline(a1, a2) -- Line: 322
    if a1.context:shouldEscapeHtml() then
        a1._html:text(a2.literal)
        return
    end

    a1._html:raw(a2.literal)
end

function u44.visitSoftLineBreak(a1, a2) -- Line: 330
    a1._html:raw((a1.context:getSoftbreak()))
end

function u44.visitHardLineBreak(a1, a2) -- Line: 334
    a1._html:tag("br", a1:getAttrs(a2, "br"), true)
    a1._html:line()
end

function u44:visitChildren(a2) -- Line: 345
    local v1
    local v2 = a2:getFirstChild()

    while v2 ~= nil do
        v1 = v2:getNext()
        self.context:render(v2)

        v2 = v1
    end
end

function u44:renderCodeBlock(a2, a3, a4) -- Line: 354; types: a2: string
    self._html:line()
    self._html:tag("pre", (self:getAttrs(a3, "pre")))
    self._html:tag("code", (self:getAttrs(a3, "code", a4)))
    self._html:text(a2)
    self._html:tag("/code")
    self._html:tag("/pre")
    self._html:line()
end

function u44:renderListBlock(a2, a3, a4) -- Line: 369; types: a3: string
    self._html:line()
    self._html:tag(a3, a4)
    self._html:line()
    self:visitChildren(a2)
    self._html:line()
    self._html:tag("/" .. a3)
    self._html:line()
end

function u44.isInTightList(a1, a2) -- Line: 385
    local v1 = a2:getParent()

    if v1 ~= nil then
        local v2 = v1:getParent()

        if v2 ~= nil then
            if v2.kind ~= "BulletList" and v2.kind ~= "OrderedList" then
                return false
            end

            return v2.tight
        end
    end

    return false
end

function u44:getAttrs(a2, a3, a4) -- Line: 399; upvalues: LinkedHashMap (val); types: a3: string
    return self.context:extendAttributes(a2, a3, if a4 == nil then LinkedHashMap.of() else a4)
end

return u44