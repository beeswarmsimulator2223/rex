-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Style.Tokens.TokenProcessingUtilities
-- Decompile time: 25.01 ms

local collectTokens, tokenOverrideValuesCompatible
local Foundation = script:FindFirstAncestor("Foundation")
local Logger = require(Foundation.Utility.Logger)

require(Foundation.Components.Types)

local function getRoundedNumber(a1) -- Line: 27; types: a1: number
    return math.round(a1 * 1000) / 1000
end

local function getRGBAValues(a1, a2) -- Line: 31; types: a1: userdata, a2: number?
    local v1 = math.round(a1.R * 255)
    local v2 = math.round(a1.G * 255)
    local v3 = math.round(a1.B * 255)

    if a2 then
        return v1, v2, v3, math.round((1 - a2) * 1000) / 1000
    end

    return v1, v2, v3
end

function collectTokens(a1, a2, a3, a4)
    -- Line: 77
    -- upvalues: collectTokens (val)
    -- types: a2: string, a3: string?, a4: boolean?
    local v1, v2, v3, v4
    local v5 = {}
    local v6 = nil
    local v7 = nil
    local v8 = a3

    for i, j in a1, v6, v7 do
        v2 = if not v8 then i else ("%*.%*"):format(v8, i)

        if type(j) ~= "table" or getmetatable(j) then
            table.insert(
                v5,
                {key = i, value = j, category = v1, fullPath = v2}
            )
        elseif not v4 then
            for k, n in (collectTokens(j, v1, v2, v4)) do
                table.insert(v5, n)
            end
        else
            v3 = false

            if type(j) == "table" then
                v3 = false

                if j.Color3 ~= nil then
                    v3 = false

                    if typeof(j.Color3) == "Color3" then
                        v3 = false

                        if j.Transparency ~= nil then
                            v3 = typeof(j.Transparency) == "number"
                        end
                    end
                end
            end

            if v3 then
                table.insert(
                    v5,
                    {key = i, value = j, category = v1, fullPath = v2}
                )
            else
                for m, i5 in (collectTokens(j, v1, v2, v4)) do
                    table.insert(v5, i5)
                end
            end
        end
    end

    return v5
end

local function getTokenValue(a1, a2) -- Line: 243; types: a2: string
    local v1 = a1

    for i, j in string.split(a2, ".") do
        if v1 ~= nil and type(v1) == "table" then
            v1 = v1[j]
            continue
        end

        return nil
    end

    return v1
end

function tokenOverrideValuesCompatible(a1, a2) -- Line: 272; upvalues: tokenOverrideValuesCompatible (val)
    if a1 ~= nil and a2 ~= nil then
        if type(a1) == "table" and type(a2) == "table" then
            for i, j in a1 do
                if not tokenOverrideValuesCompatible(j, a2[i]) then
                    return false
                end
            end

            for k in a2 do
                if a1[k] == nil then
                    return false
                end
            end

            return true
        end

        return (typeof(a1)) == typeof(a2)
    end

    return false
end

return {
    isColorStyle = function(a1) -- Line: 19
        local v1 = false

        if type(a1) == "table" then
            v1 = false

            if a1.Color3 ~= nil then
                v1 = false

                if typeof(a1.Color3) == "Color3" then
                    v1 = false

                    if a1.Transparency ~= nil then
                        v1 = typeof(a1.Transparency) == "number"
                    end
                end
            end
        end

        return v1
    end,
    formatColorPreviewHTML = function(a1, a2) -- Line: 39; types: a1: userdata, a2: number?
        local v1, v2, v3, v4
        local v5 = math.round(a1.R * 255)
        local v6 = math.round(a1.G * 255)
        local v7 = math.round(a1.B * 255)

        if not a2 then
            v1 = v5
            v2 = v6
            v3 = v7
            v4 = nil
        else
            v1 = v5
            v2 = v6
            v3 = v7
            v4 = math.round((1 - a2) * 1000) / 1000
        end

        return (("<span class=\"color-preview\" style=\"background-color: rgba(%*,%*,%*,%*);\"></span>"):format(v1, v2, v3, v4 or 1))
    end,
    formatTokenValue = function(a1) -- Line: 45
        local v1, v2, v3

        if typeof(a1) == "Color3" then
            return (("rgb(%*, %*, %*)"):format(math.round(a1.R * 255), math.round(a1.G * 255), (math.round(a1.B * 255))))
        end

        if typeof(a1) == "number" then
            return (tostring((math.round(a1 * 1000)) / 1000))
        end

        local v4 = false

        if type(a1) == "table" then
            v4 = false

            if a1.Color3 ~= nil then
                v4 = false

                if typeof(a1.Color3) == "Color3" then
                    v4 = false

                    if a1.Transparency ~= nil then
                        v4 = typeof(a1.Transparency) == "number"
                    end
                end
            end
        end

        if not v4 then
            return (tostring(a1))
        end

        local Color3_2 = a1.Color3
        local Transparency_2 = a1.Transparency
        local v5 = math.round(Color3_2.R * 255)
        local v6 = math.round(Color3_2.G * 255)
        local v7 = math.round(Color3_2.B * 255)

        if not Transparency_2 then
            v4 = v5
            v1 = v6
            v2 = v7
            v3 = nil
        else
            v4 = v5
            v1 = v6
            v2 = v7
            v3 = math.round((1 - Transparency_2) * 1000) / 1000
        end

        return (("rgba(%*, %*, %*, %*)"):format(v4, v1, v2, v3))
    end,
    formatTokenValueHTML = function(a1) -- Line: 60
        local v1, v2, v3, v4, v5, v6

        if typeof(a1) == "Color3" then
            v1 = (math.round(a1.R * 255))
            v4 = (math.round(a1.G * 255))
            v5 = math.round(a1.B * 255)

            return (("<span class=\"color\">%* rgb(%*, %*, %*)</span>"):format(("<span class=\"color-preview\" style=\"background-color: rgba(%*,%*,%*,%*);\"></span>"):format(math.round(a1.R * 255), math.round(a1.G * 255), math.round(a1.B * 255), 1), v1, v4, v5))
        end

        if typeof(a1) == "number" then
            return (tostring((math.round(a1 * 1000)) / 1000))
        end

        v1 = false

        if type(a1) == "table" then
            v1 = false

            if a1.Color3 ~= nil then
                v1 = false

                if typeof(a1.Color3) == "Color3" then
                    v1 = false

                    if a1.Transparency ~= nil then
                        v1 = typeof(a1.Transparency) == "number"
                    end
                end
            end
        end

        if not v1 then
            return (tostring(a1))
        end

        local Color3_2 = a1.Color3
        local Transparency_2 = a1.Transparency
        local v7 = math.round(Color3_2.R * 255)
        local v8 = math.round(Color3_2.G * 255)
        local v9 = math.round(Color3_2.B * 255)

        if not Transparency_2 then
            v1 = v7
            v4 = v8
            v5 = v9
            v6 = nil
        else
            v1 = v7
            v4 = v8
            v5 = v9
            v6 = math.round((1 - Transparency_2) * 1000) / 1000
        end

        local Color3_3 = a1.Color3
        local Transparency_3 = a1.Transparency
        local v10 = math.round(Color3_3.R * 255)
        local v11 = math.round(Color3_3.G * 255)
        local v12 = math.round(Color3_3.B * 255)

        if not Transparency_3 then
            v8 = v10
            v9 = v11
            v2 = v12
            v3 = nil
        else
            v8 = v10
            v9 = v11
            v2 = v12
            v3 = math.round((1 - Transparency_3) * 1000) / 1000
        end

        return (("<span class=\"color\">%* rgba(%*, %*, %*, %*)</span>"):format(("<span class=\"color-preview\" style=\"background-color: rgba(%*,%*,%*,%*);\"></span>"):format(v8, v9, v2, v3 or 1), v1, v4, v5, v6))
    end,
    collectTokens = collectTokens,
    collectTokensWithSubcategories = function(a1, a2, a3, a4)
        -- Line: 104
        -- upvalues: collectTokens (val)
        -- types: a2: string, a3: string?, a4: boolean?
        local v1, v2, v3, v4, v5
        local v6 = {}
        local v7 = nil
        local v8 = nil
        local v9 = a3

        for i, j in a1, v7, v8 do
            v2 = if not v9 then i else ("%*.%*"):format(v9, i)

            if type(j) ~= "table" then
                v3 = if not v9 then "Default" else v9:split(".")[1]

                if not v6[v3] then
                    v6[v3] = {}
                end

                table.insert(
                    v6[v3],
                    {key = i, value = j, category = v1, fullPath = v2}
                )
            elseif v5 then
                v3 = false

                if type(j) == "table" then
                    v3 = false

                    if j.Color3 ~= nil then
                        v3 = false

                        if typeof(j.Color3) == "Color3" then
                            v3 = false

                            if j.Transparency ~= nil then
                                v3 = typeof(j.Transparency) == "number"
                            end
                        end
                    end
                end

                if v3 then
                    v3 = if not v9 then "Default" else v9:split(".")[1]

                    if not v6[v3] then
                        v6[v3] = {}
                    end

                    table.insert(
                        v6[v3],
                        {key = i, value = j, category = v1, fullPath = v2}
                    )
                elseif v9 then
                    v3 = collectTokens(j, v1, v2, v5)
                    v4 = v9:split(".")[1]

                    if not v6[v4] then
                        v6[v4] = {}
                    end

                    for m, i5 in v3 do
                        table.insert(v6[v4], i5)
                    end
                else
                    v3 = collectTokens(j, v1, i, v5)

                    if #v3 > 0 then
                        v6[i] = v3
                    end
                end
            elseif v9 then
                v3 = collectTokens(j, v1, v2, v5)
                v4 = v9:split(".")[1]

                if not v6[v4] then
                    v6[v4] = {}
                end

                for k, n in v3 do
                    table.insert(v6[v4], n)
                end
            else
                v3 = collectTokens(j, v1, i, v5)

                if #v3 > 0 then
                    v6[i] = v3
                end
            end
        end

        return v6
    end,
    hasSubcategories = function(a1) -- Line: 168
        local v1
        local v2 = nil
        local v3 = nil

        for i, j in a1, v2, v3 do
            if type(j) == "table" then
                v1 = false

                for k, n in j do
                    if type(n) ~= "table" and typeof(n) ~= "Color3" and typeof(n) ~= "number" then
                        continue
                    end

                    v1 = true
                    break
                end

                if v1 then
                    return true
                end
            end
        end

        return false
    end,
    sortTokens = function(a1, a2, a3) -- Line: 196; types: a1: string, a2: string, a3: boolean?
        local v1, v2

        if a1:find("(%u%a+)_(%d+)%.?(%u?%w*)") and a2:find("(%u%a+)_(%d+)%.?(%u?%w*)") then
            local v3
            v1, v2, v3 = a1:match("(%u%a+)_(%d+)%.?(%u?%w*)")
            local v4, v5, v6 = a2:match("(%u%a+)_(%d+)%.?(%u?%w*)")

            if v1 ~= v4 then
                return a1 < a2
            end

            if v2 == v5 then
                return v3 < v6
            end

            return (tonumber(v2)) < tonumber(v5)
        end

        if not a3 then
            return a1 < a2
        end

        v1 = a1:match("| (%-?[%d.]+) |$")
        v2 = a2:match("| (%-?[%d.]+) |$")

        return (tonumber(v1)) < tonumber(v2)
    end,
    orderedTokenCategories = {
        "Color",
        "Stroke",
        "Size",
        "Radius",
        "Padding",
        "Margin",
        "Gap",
        "Typography",
        "FontSize",
        "FontWeight",
        "LineHeight",
        "Ease",
        "Time",
        "Inverse",
        "DarkMode",
        "LightMode",
        "Config",
    },
    getTokenValue = getTokenValue,
    setTokenValue = function(a1, a2, a3) -- Line: 255; types: a2: string
        local v1
        local v2 = string.split(a2, ".")
        local v3 = a1
        local v4 = #v2 - 1

        for i = 1, v4 do
            v1 = v2[i]

            if v3[v1] == nil then
                return
            end

            v3 = v3[v1]
        end

        v4 = v2[#v2]

        if v3 and v4 then
            v3[v4] = a3
        end
    end,
    resolveTokenOverride = function(a1, a2, a3)
        -- Line: 306
        -- upvalues: getTokenValue (val), Logger (val), tokenOverrideValuesCompatible (val)
        -- types: a2: string
        local v1, v2

        if type(a3) ~= "string" then
            v1 = a3
        else
            v2 = getTokenValue(a1, a3)

            if v2 ~= nil then
                v1 = v2
            else
                Logger:warning((("Token override skipped: unknown source token path \"%*\""):format(a3)))

                v1 = nil
            end
        end

        if v1 == nil then
            return nil
        end

        v2 = getTokenValue(a1, a2)

        if v2 == nil then
            Logger:warning((("Token override skipped: unknown target token path \"%*\""):format(a2)))
            return nil
        end

        if tokenOverrideValuesCompatible(v2, v1) then
            return v1
        end

        Logger:warning((("Token override skipped: type or shape mismatch for \"%*\""):format(a2)))

        return nil
    end,
    _resolveTokenOverrideSource = function(a1, a2) -- Line: 293; upvalues: getTokenValue (val), Logger (val)
        if type(a2) ~= "string" then
            return a2
        end

        local v1 = getTokenValue(a1, a2)

        if v1 ~= nil then
            return v1
        end

        Logger:warning((("Token override skipped: unknown source token path \"%*\""):format(a2)))

        return nil
    end,
}