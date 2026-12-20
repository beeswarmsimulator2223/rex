-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.StyleSheet.getOverrideAttributes
-- Decompile time: 2.26 ms

local emitLeafAttributes
local Foundation = script:FindFirstAncestor("Foundation")

require(Foundation.Enums.ColorMode)
require(Foundation.Enums.Device)
require(Foundation.Enums.ThemeName)

local TokenProcessingUtilities = require(Foundation.Providers.Style.Tokens.TokenProcessingUtilities)
local Tokens = require(Foundation.Providers.Style.Tokens)

local function tokenPathToAttributeBase(a1) -- Line: 15; types: a1: string
    return (a1:gsub("%.", "")):gsub("_", "")
end

function emitLeafAttributes(a1, a2, a3)
    -- Line: 20
    -- upvalues: emitLeafAttributes (val)
    -- types: a1: table, a2: string
    if type(a3) ~= "table" then
        a1[a2] = a3
        return
    end

    for i, j in a3 do
        emitLeafAttributes(a1, a2 .. tostring(i), j)
    end
end

return function(a1, a2, a3, a4)
    -- Line: 37
    -- upvalues: Tokens (val), TokenProcessingUtilities (val), emitLeafAttributes (val)
    local v1 = {}

    if a4 and next(a4) then
        local v2
        local v3 = Tokens.getTokens(a2, a3, 1, nil, a1)

        for i, j in a4 do
            v2 = TokenProcessingUtilities.resolveTokenOverride(v3, i, j)

            if v2 ~= nil then
                emitLeafAttributes(v1, (i:gsub("%.", "")):gsub("_", ""), v2)
            end
        end

        return v1
    end

    return v1
end