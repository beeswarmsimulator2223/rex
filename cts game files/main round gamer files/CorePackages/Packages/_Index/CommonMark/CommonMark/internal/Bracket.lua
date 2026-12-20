-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.Bracket
-- Decompile time: 1.45 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.internal.Delimiter)
require(CommonMark.parser.beta.Position)
require(CommonMark.node.Text)

local u18 = {}
u18.__index = u18

local function new(a1, a2, a3, a4, a5, a6, a7) -- Line: 47; upvalues: u18 (val)
    return (setmetatable(
        {
            allowed = true,
            bracketAfter = false,
            contentNestingDepth = 0,
            markerNode = a1,
            markerPosition = a2,
            bracketNode = a3,
            bracketPosition = a4,
            contentPosition = a5,
            previous = a6,
            previousDelimiter = a7,
        },
        u18
    ))
end

function u18.link(a1, a2, a3, a4, a5) -- Line: 70; upvalues: u18 (val)
    return (setmetatable(
        {
            allowed = true,
            bracketAfter = false,
            contentNestingDepth = 0,
            bracketNode = a1,
            bracketPosition = a2,
            contentPosition = a3,
            previous = a4,
            previousDelimiter = a5,
        },
        u18
    ))
end

function u18.withMarker(a1, a2, a3, a4, a5, a6, a7) -- Line: 80; upvalues: u18 (val)
    return (setmetatable(
        {
            allowed = true,
            bracketAfter = false,
            contentNestingDepth = 0,
            markerNode = a1,
            markerPosition = a2,
            bracketNode = a3,
            bracketPosition = a4,
            contentPosition = a5,
            previous = a6,
            previousDelimiter = a7,
        },
        u18
    ))
end

return u18