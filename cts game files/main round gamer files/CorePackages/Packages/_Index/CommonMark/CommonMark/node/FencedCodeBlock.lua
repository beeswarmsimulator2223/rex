-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.FencedCodeBlock
-- Decompile time: 1.58 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Node = require(CommonMark.node.Node)

local function checkFenceLengths(a1, a2) -- Line: 28; types: a1: number?, a2: number?
    if a1 ~= nil and a2 ~= nil and a2 < a1 then
        error("fence lengths required to be: closingFenceLength >= openingFenceLength")
    end
end

local function getOpeningFenceLength(a1) -- Line: 36
    return a1._openingFenceLength
end

local function setOpeningFenceLength(a1, a2) -- Line: 40; types: a2: number?
    if a2 ~= nil and a2 < 3 then
        error("openingFenceLength needs to be >= 3")
    end

    local _closingFenceLength = a1._closingFenceLength

    if a2 ~= nil and _closingFenceLength ~= nil and _closingFenceLength < a2 then
        error("fence lengths required to be: closingFenceLength >= openingFenceLength")
    end

    a1._openingFenceLength = a2
end

local function getClosingFenceLength(a1) -- Line: 48
    return a1._closingFenceLength
end

local function setClosingFenceLength(a1, a2) -- Line: 52; types: a2: number?
    if a2 ~= nil and a2 < 3 then
        error("closingFenceLength needs to be >= 3")
    end

    local _openingFenceLength = a1._openingFenceLength

    if _openingFenceLength ~= nil and a2 ~= nil and a2 < _openingFenceLength then
        error("fence lengths required to be: closingFenceLength >= openingFenceLength")
    end

    a1._closingFenceLength = a2
end

return function()
    -- Line: 65
    -- upvalues: Node (val), getOpeningFenceLength (val), setOpeningFenceLength (val), getClosingFenceLength (val)
    -- upvalues: setClosingFenceLength (val)
    local v1 = Node.new("FencedCodeBlock", true)
    v1.fenceCharacter = nil
    v1._openingFenceLength = nil
    v1._closingFenceLength = nil
    v1.fenceIndent = 0
    v1.info = nil
    v1.literal = nil
    v1.getOpeningFenceLength = getOpeningFenceLength
    v1.setOpeningFenceLength = setOpeningFenceLength
    v1.getClosingFenceLength = getClosingFenceLength
    v1.setClosingFenceLength = setClosingFenceLength

    return v1
end