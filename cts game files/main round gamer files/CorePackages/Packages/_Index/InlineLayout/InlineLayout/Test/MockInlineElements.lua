-- Script path: game:GetService("CorePackages").Packages._Index.InlineLayout.InlineLayout.Test.MockInlineElements
-- Decompile time: 3.13 ms

local InlineLayout = script:FindFirstAncestor("InlineLayout")
local Parent = InlineLayout.Parent
local React = require(Parent.React)
local InlineElementType = require(InlineLayout.Utils.InlineElementType)
local u13 = {}
u13.__index = u13
u13.__type = InlineElementType

function u13.new(a1, a2) -- Line: 12; upvalues: u13 (val); types: a1: number, a2: boolean?
    local v1 = setmetatable(
        {},
        u13
    )
    v1.width = a1
    v1.canForceSplit = a2

    return v1
end

function u13.getWidth(a1) -- Line: 19
    return a1.width
end

function u13.split(a1, a2, a3) -- Line: 23; upvalues: u13 (val); types: a1: table, a2: number, a3: boolean?
    return u13.new(a1.width, a1.canForceSplit)
end

function u13.render(a1, a2, a3) -- Line: 28; upvalues: React (val); types: a1: table, a3: number
    return React.createElement(
        "TextLabel",
        {
            key = tostring(a3),
            LayoutOrder = a3,
            Size = UDim2.fromOffset(a1.width, 20),
            Text = ("%*"):format(a2),
        }
    )
end

local u18 = {}
u18.__index = u18
u18.__type = InlineElementType

function u18.new(a1, a2) -- Line: 42; upvalues: u18 (val); types: a1: number, a2: boolean?
    local v1 = setmetatable(
        {},
        u18
    )
    v1.width = a1
    v1.canForceSplit = a2

    return v1
end

function u18.getWidth(a1) -- Line: 49
    return a1.width
end

function u18.split(a1, a2, a3) -- Line: 53; upvalues: u18 (val); types: a1: table, a2: number, a3: boolean?
    local v1 = math.floor(a1.width / 2)
    local v2 = v1
    local v3 = a1.width - v1

    if a3 and a2 < v1 then
        v2 = a2
        v3 = a1.width - a2
    end

    return (u18.new(v2, a1.canForceSplit)), (u18.new(v3, a1.canForceSplit))
end

function u18.render(a1, a2, a3) -- Line: 70; upvalues: React (val); types: a1: table, a3: number
    return React.createElement(
        "TextLabel",
        {
            key = tostring(a3),
            LayoutOrder = a3,
            Size = UDim2.fromOffset(a1.width, 20),
            Text = ("%*"):format(a2),
        }
    )
end

return {MockInlineElement = u13, SplittableMockInlineElement = u18}