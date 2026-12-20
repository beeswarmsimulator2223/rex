-- Script path: game:GetService("CorePackages").Packages._Index.InlineLayout.InlineLayout.Components.InlineLayout.InlineLayoutElements.InlineSpanElement
-- Decompile time: 7.84 ms

local v1
local Parent = script:FindFirstAncestor("Components").Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Dash = require(Parent_2.Dash)
local InlineElementType = require(Parent.Utils.InlineElementType)

require(Parent.Components.InlineLayout.InlineLayoutElements.RenderableInlineElement)

local HardBreakElement = require(Parent.Components.InlineLayout.InlineLayoutElements.HardBreakElement)
local isInlineElement = require(Parent.Utils.isInlineElement)
local renderInMeasuredFrame = require(Parent.Utils.renderInMeasuredFrame)
local u37 = {}
u37.__index = u37
u37.__type = InlineElementType

local function getSplitPoint(a1, a2) -- Line: 21; types: a1: table, a2: number
    local v1
    local v2 = 0

    for i, j in a1 do
        v1 = j:getWidth()

        if a2 < v2 + v1 then
            return i, a2 - v2
        end

        v2 = v2 + v1
    end

    return -1, -1
end

local function handleSplitTrailingElement(a1, a2, a3, a4, a5, a6)
    -- Line: 33
    -- types: a4: number, a5: boolean, a6: boolean?
    if a5 then
        return nil, a3
    end

    if a3.canForceSplit and a6 then
        local v1, v2 = a3:split(a4, true)
        return v1, v2
    end

    return a1, a2
end

function u37.new(a1, a2, a3, a4)
    -- Line: 57
    -- upvalues: u37 (val), isInlineElement (val), HardBreakElement (val)
    -- types: a1: function, a3: table, a4: number?
    local v1 = setmetatable(
        {},
        u37
    )
    v1.WrapperElement = a1
    v1.wrapperElementProps = a2
    v1.Elements = {}
    v1.startingIndex = a4 or 1
    local v2 = nil
    local v3 = nil

    for i, j in a3, v2, v3 do
        if not isInlineElement(j) then
            warn("InlineSpanElement: invalid element provided. Only non inline elements, excluding HardBreakElement, are allowed.")
        elseif j ~= HardBreakElement then
            table.insert(v1.Elements, j)
        else
            warn("InlineSpanElement: invalid element provided. Only non inline elements, excluding HardBreakElement, are allowed.")
        end
    end

    if #v1.Elements == 0 then
        warn("InlineSpanElement: no elements provided")
    end

    v1.canForceSplit = if not (#v1.Elements > 0) then
        false
    else
        v1.Elements[#v1.Elements].canForceSplit

    return v1
end

function u37:getWidth() -- Line: 86; upvalues: Dash (val)
    return Dash.sum(
        Dash.map(
            self.Elements,
            function(a1) -- Line: 87
                return a1:getWidth()
            end
        )
    )
end

function u37:_splitChildAtIndex(a2, a3) -- Line: 92; types: self: table, a2: number, a3: number
    local v1, v2 = self.Elements[a2]:split(a3, false)
    return v1, v2, v1:getWidth() <= a3
end

function u37:split(a2, a3)
    -- Line: 102
    -- upvalues: getSplitPoint (val), u37 (val)
    -- types: self: table, a2: number, a3: boolean?
    local v1 = {}
    local v2 = {}
    local v3, v4 = getSplitPoint(self.Elements, a2)

    if v3 == -1 then
        return self, nil
    end

    local v5 = v3 + 1
    local v6, v7, v8 = self:_splitChildAtIndex(v3, v4)

    if not v8 then
        local v9
        local v10 = self.Elements[v3]
        local v11 = v3 > 1
        local v12 = nil

        if v11 then
            v9 = v10
        elseif not v10.canForceSplit or not a3 then
            v12 = v6
            v9 = v7
        else
            local v13, v14 = v10:split(v4, true)
            v12 = v13
            v9 = v14
        end

        v6 = v12
        v7 = v9
    end

    if v3 > 1 then
        table.move(self.Elements, 1, v3 - 1, 1, v1)
    end

    if v6 then
        table.insert(v1, v6)

        v5 = v5 - 1
    end

    if v7 then
        table.insert(v2, v7)
    end

    if v3 < #self.Elements then
        table.move(self.Elements, v3 + 1, #self.Elements, #v2 + 1, v2)
    end

    local v15 = u37.new(self.WrapperElement, self.wrapperElementProps, v1, self.startingIndex)

    if #v2 > 0 then
        return v15, (u37.new(self.WrapperElement, self.wrapperElementProps, v2, v5))
    end

    return v15, nil
end

function u37:trimStart() -- Line: 150; upvalues: u37 (val)
    local v1, v2
    local v3 = nil
    local v4 = nil

    for i, j in self.Elements, v3, v4 do
        if (if not j.trimStart then j else j:trimStart()) == j and i == 1 then
            return v5
        end

        if v1 ~= nil then
            v2 = {v1}
            table.move(v5.Elements, i + 1, #v5.Elements, 2, v2)

            return u37.new(v5.WrapperElement, v5.wrapperElementProps, v2, v5.startingIndex + i - 1)
        end
    end

    return nil
end

function u37:render(a2, a3)
    -- Line: 170
    -- upvalues: Dash (val), renderInMeasuredFrame (val), React (val)
    -- types: self: table, a3: number
    return React.createElement(
        self.WrapperElement,
        Dash.join(
            self.wrapperElementProps,
            {id = a2, LayoutOrder = a3}
        ),
        (Dash.map(
            self.Elements,
            function(a1, a2_2) -- Line: 172; upvalues: renderInMeasuredFrame (upval), a2 (val), self (val)
                return renderInMeasuredFrame(a1:render(("%*-%*"):format(a2, self.startingIndex + a2_2 - 1), a2_2), a1:getWidth(), a2_2)
            end
        ))
    )
end

return u37