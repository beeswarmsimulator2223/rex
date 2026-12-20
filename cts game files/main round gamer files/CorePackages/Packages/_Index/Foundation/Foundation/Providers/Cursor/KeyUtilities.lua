-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Cursor.KeyUtilities
-- Decompile time: 3.52 ms

local Foundation = script:FindFirstAncestor("Foundation")
local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local CursorType = require(Foundation.Enums.CursorType)

require(Foundation.Providers.Style.Tokens)
require(Foundation.Components.Types)

local function migrateCursorType(a1) -- Line: 52; upvalues: CursorType (val)
    local v1 = tostring(a1)
    local gsub = string.gsub

    return CursorType[(gsub(v1, if not v1:find("Kind") then "CursorType%." else "CursorKind%.", ""))]
end

return {
    encodeKey = function(a1, a2, a3, a4, a5)
        -- Line: 11
        -- upvalues: ColorNamespace (val)
        -- types: a2: userdata?, a3: number?, a4: number?
        local v1 = a2 or UDim.new(0, 0)
        local Thicker = a1.Stroke.Thicker
        local v2 = a4 or Thicker
        local v3 = (a3 or a1.Size.Size_150) - v2

        return v1.Scale
            .. " "
                .. v1.Offset
                    .. " " .. v3 .. " " .. v2 .. " " .. (a5 or ColorNamespace.Color)
    end,
    decodeKey = function(a1) -- Line: 27
        local v1
        local v2 = tonumber((if typeof(a1) ~= "string" then a1 else string.split(a1, " "))[1])
        local v3 = tonumber(v1[2])
        local v4 = tonumber(v1[3])
        local v5 = tonumber(v1[4])
        local v6 = v1[5]

        return UDim.new(v2, (math.max(0, v3 + v4))), v4, v5, v6
    end,
    encodeCursorTypeKey = function(a1, a2) -- Line: 40; upvalues: ColorNamespace (val)
        return a1 .. " " .. (a2 or ColorNamespace.Color)
    end,
    decodeCursorTypeKey = function(a1) -- Line: 45
        local v1 = if typeof(a1) ~= "string" then a1 else string.split(a1, " ")
        return v1[1], v1[2]
    end,
    mapCursorToKey = function(a1, a2) -- Line: 58; upvalues: ColorNamespace (val), CursorType (val)
        if typeof(a1) == "table" then
            local radius = a1.radius
            local offset = a1.offset
            local borderWidth = a1.borderWidth
            local v1 = radius or UDim.new(0, 0)
            local Thicker = a2.Stroke.Thicker
            local v2 = borderWidth or Thicker

            return v1.Scale
                .. " "
                    .. v1.Offset
                        .. " "
                            .. (offset or a2.Size.Size_150) - v2
                                .. " " .. v2 .. " " .. ColorNamespace.Color
        end

        if a1 == nil then
            local v3 = UDim.new(0, 0)
            local v4 = a2.Stroke.Thicker

            return v3.Scale
                .. " "
                    .. v3.Offset
                        .. " "
                            .. a2.Size.Size_150 - v4
                                .. " " .. v4 .. " " .. ColorNamespace.Color
        end

        if typeof(a1) ~= "userdata" then
            return a1 .. " " .. ColorNamespace.Color
        end

        local v5 = tostring(a1)
        local gsub = string.gsub

        return CursorType[(gsub(v5, if not v5:find("Kind") then "CursorType%." else "CursorKind%.", ""))]
            .. " " .. ColorNamespace.Color
    end,
}