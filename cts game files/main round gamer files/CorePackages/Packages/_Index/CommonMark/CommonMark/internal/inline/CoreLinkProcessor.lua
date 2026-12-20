-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.inline.CoreLinkProcessor
-- Decompile time: 2.60 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.parser.InlineParserContext)
require(CommonMark.parser.beta.LinkInfo)
require(CommonMark.parser.beta.LinkProcessor)

local LinkResult = require(CommonMark.parser.beta.LinkResult)
local Nodes = require(CommonMark.node.Nodes)

require(CommonMark.parser.beta.Scanner)

local u33 = {}
u33.__index = u33

function u33.new(a1, a2) -- Line: 30; upvalues: u33 (val); types: a1: boolean?, a2: boolean?
    return (setmetatable(
        {_linkEnabled = a1 ~= false, _imageEnabled = a2 ~= false},
        u33
    ))
end

local function process(a1, a2, a3, a4, a5)
    -- Line: 41
    -- upvalues: LinkResult (val), Nodes (val)
    -- types: a1: table, a4: string?, a5: string?
    local v1 = a2:marker()

    if v1 ~= nil and v1.literal == "!" and a1._imageEnabled then
        return LinkResult.wrapTextIn(Nodes.Image(a4, a5), a3:position()):includeMarker()
    end

    if not a1._linkEnabled then
        return LinkResult.none()
    end

    return LinkResult.wrapTextIn(Nodes.Link(a4, a5), a3:position())
end

function u33.process(a1, a2, a3, a4) -- Line: 58; upvalues: process (val), LinkResult (val)
    if a2:destination() ~= nil then
        return process(a1, a2, a3, a2:destination(), a2:title())
    end

    local v1 = a2:label()
    local v2 = a4:getDefinition("LinkReferenceDefinition", if v1 == nil then a2:text() else if v1 == "" then a2:text() else v1)

    if v2 ~= nil then
        return process(a1, a2, a3, v2.destination, v2.title)
    end

    return LinkResult.none()
end

return u33