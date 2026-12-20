-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.StyleSheet.createStyleSheetRules
-- Decompile time: 5.29 ms

local v1
local Parent = script.Parent
local Foundation = script:FindFirstAncestor("Foundation")
local Parent_2 = Foundation.Parent
local React = require(Parent_2.React)
local StyleRule = require(Parent.StyleRule)

require(Parent.Rules.Types)
require(Foundation.Enums.ColorMode)
require(Foundation.Enums.Device)

local Flags = require(Foundation.Utility.Flags)
require(Parent.getOverrideAttributes)

local scaleValue = require(Foundation.Utility.scaleValue)

local function insertRule(a1, a2, a3)
    -- Line: 23
    -- upvalues: React (val), StyleRule (val)
    -- types: a1: table, a3: string
    local properties = a2.properties
    local v1 = "." .. a3
    local v2 = v1
        .. (if a2.modifier == nil then "" else ":" .. a2.modifier)
            .. (if a2.pseudo == nil then "" else " ::" .. a2.pseudo)

    if a2.pseudoName ~= nil then
        v2 = v2 .. " #" .. a2.pseudoName
    end

    if a2.pseudo ~= nil and a2.pseudoName == nil then
        local v3
        v2 = v2 .. ", " .. v1 .. v3 .. " > " .. a2.pseudo
    end

    table.insert(
        a1,
        (React.createElement(
            StyleRule,
            {key = v2, Priority = a2.priority, Selector = v2, properties = properties}
        ))
    )
end

local function updateRuleAttributes(a1, a2, a3, a4, a5)
    -- Line: 51
    -- upvalues: Flags (val), scaleValue (val)
    -- types: a1: userdata, a2: table?, a3: table, a4: number?
    local name, v1, v2
    local v3 = not Flags.FoundationDisableTokenScaling and a4 or 1
    local v4 = a2 or {}
    local v5 = nil
    local v6 = nil
    local v7 = a5

    for i, j in v4, v5, v6 do
        v1 = if not v7 then nil else v7[j.name]
        v2 = scaleValue(if v1 == nil then j.value else v1, v3)

        if v8[j.name] ~= v2 then
            name = j.name
            v9:SetAttribute(name, v2)

            v8[j.name] = v2
        end
    end
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 72
    -- upvalues: updateRuleAttributes (val), insertRule (val)
    -- types: a1: table, a2: table, a3: userdata?, a4: table?, a5: number?
    local v1, v2, v3
    local v4 = {}
    local v5 = nil
    local v6 = nil
    local v7, v8, v9, v10, v11 = a1, a3, a4, a5, a6

    for i, j in a2, v5, v6 do
        v1 = v7[i]

        if v1 ~= nil then
            if v8 and v9 then
                updateRuleAttributes(v8, v1.attributes, v9, v10, v11)
            end

            insertRule(v4, v1, i)

            if v1.children then
                v2 = nil
                v3 = nil

                for k, n in v1.children, v2, v3 do
                    if v8 and v9 then
                        updateRuleAttributes(v8, n.attributes, v9, v10, v11)
                    end

                    insertRule(v4, n, n.tag)
                end
            end
        end
    end

    return v4
end