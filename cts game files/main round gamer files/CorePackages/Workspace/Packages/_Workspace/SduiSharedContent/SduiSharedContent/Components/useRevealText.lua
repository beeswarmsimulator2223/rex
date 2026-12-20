-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.useRevealText
-- Decompile time: 12.50 ms

local Parent = (script:FindFirstAncestor("SduiSharedContent")).Parent
local React = require(Parent.React)

local function getDelimiter(a1) -- Line: 17; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        return a1
    end

    return " "
end

local function getRevealInterval(a1) -- Line: 24; types: a1: number?
    if a1 == nil then
        return 0.05
    end

    return (math.max(a1, 0))
end

local function shouldRenderDelimiter(a1) -- Line: 31; types: a1: boolean?
    return not a1
end

local function getTagName(a1, a2) -- Line: 35; types: a1: string, a2: boolean
    return string.match(a1, if not a2 then "^<%s*([%w]+)" else "^<%s*/%s*([%w]+)")
end

local function isSelfClosingTag(a1, a2) -- Line: 40; types: a1: string, a2: string?
    local v1 = true

    if a2 ~= "br" then
        v1 = string.match(a1, "/%s*>$") ~= nil
    end

    return v1
end

local function removeLastMatchingTag(a1, a2) -- Line: 44; types: a1: table, a2: string
    for i = #a1, 1, -1 do
        if a1[i] == a2 then
            table.remove(a1, i)
            return
        end
    end
end

local function buildBalancedText(a1, a2) -- Line: 53; types: a1: table, a2: table
    local v1 = table.concat(a1)

    for i = #a2, 1, -1 do
        v1 = v1 .. ("</%*>"):format(a2[i])
    end

    return v1
end

local function appendFrame(a1, a2, a3) -- Line: 61; types: a1: table, a2: table, a3: table
    local v1 = table.concat(a2)

    for i = #a3, 1, -1 do
        v1 = v1 .. ("</%*>"):format(a3[i])
    end

    if v1 ~= a1[#a1] then
        table.insert(a1, v1)
    end
end

local function buildRevealTextFrames(a1, a2, a3, a4)
    -- Line: 68
    -- upvalues: removeLastMatchingTag (val)
    -- types: a1: string?, a2: string?, a3: boolean?, a4: boolean?
    if a1 ~= nil and a1 ~= "" then
        local v1, v2, v3, v4, v5, v6
        local v7 = if a2 == nil then " " else if a2 ~= "" then a2 else " "
        local v8 = {}
        local v9 = {}
        local v10 = {}
        local v11 = false
        local v12 = 1
        local v13 = #a1
        local v14 = #v7

        while v12 <= v13 do
            v1 = false

            if v14 > 0 then
                v5 = v12 + v14 - 1

                if string.sub(a1, v12, v5) == v7 then
                    if v11 then
                        v2 = table.concat(v9)

                        for i = #v10, 1, -1 do
                            v2 = v2 .. ("</%*>"):format(v10[i])
                        end

                        if v2 ~= v8[#v8] then
                            table.insert(v8, v2)
                        end

                        v11 = false
                    end

                    if not a4 then
                        table.insert(v9, v7)
                    end

                    v12 = v12 + v14
                    v1 = true
                elseif a3 and string.sub(a1, v12, v12) == "<" then
                    v2 = string.find(a1, ">", v12, true)

                    if v2 then
                        v3 = string.sub(a1, v12, v2)
                        table.insert(v9, v3)

                        v5 = string.match(v3, if not (string.sub(v3, 1, 2) == "</") then "^<%s*([%w]+)" else "^<%s*/%s*([%w]+)")

                        if v5 then
                            if not v4 then
                                v6 = true

                                if v5 ~= "br" then
                                    v6 = string.match(v3, "/%s*>$") ~= nil
                                end

                                if not v6 then
                                    table.insert(v10, v5)
                                end
                            else
                                removeLastMatchingTag(v10, v5)
                            end
                        end

                        v12 = v2 + 1
                        v1 = true
                    end
                end
            elseif a3 and string.sub(a1, v12, v12) == "<" then
                v2 = string.find(a1, ">", v12, true)

                if v2 then
                    v3 = string.sub(a1, v12, v2)
                    table.insert(v9, v3)

                    v5 = string.match(v3, if not (string.sub(v3, 1, 2) == "</") then "^<%s*([%w]+)" else "^<%s*/%s*([%w]+)")

                    if v5 then
                        if not v4 then
                            v6 = true

                            if v5 ~= "br" then
                                v6 = string.match(v3, "/%s*>$") ~= nil
                            end

                            if not v6 then
                                table.insert(v10, v5)
                            end
                        else
                            removeLastMatchingTag(v10, v5)
                        end
                    end

                    v12 = v2 + 1
                    v1 = true
                end
            end

            if not v1 then
                table.insert(v9, (string.sub(a1, v12, v12)))

                v11 = true
                v12 = v12 + 1
            end
        end

        v1 = table.concat(v9)

        for j = #v10, 1, -1 do
            v1 = v1 .. ("</%*>"):format(v10[j])
        end

        if v1 ~= v8[#v8] then
            table.insert(v8, v1)
        end

        return v8
    end

    return {a1 or ""}
end

return function(a1) -- Line: 133; upvalues: React (val), buildRevealTextFrames (val); types: a1: table
    local u30
    local text = a1.text
    local delimiter = a1.delimiter
    local removeDelimiter = a1.removeDelimiter
    local richText = a1.richText
    local revealInterval = a1.revealInterval
    local v1 = {text, delimiter, richText, removeDelimiter}
    local u14 = React.useMemo(
        function()
            -- Line: 140
            -- upvalues: buildRevealTextFrames (upval), text (val), delimiter (val), richText (val)
            -- upvalues: removeDelimiter (val)
            return (buildRevealTextFrames(text, delimiter, richText, removeDelimiter))
        end,
        v1
    )
    local u19 = if revealInterval ~= nil then math.max(revealInterval, 0) else 0.05
    v1, u30 = React.useState(if u19 ~= 0 then u14[1] else u14[#u14])
    local v2 = {u14, u19}

    React.useEffect(
        function() -- Line: 147; upvalues: u19 (val), u30 (val), u14 (val)
            local u2 = task.spawn(function() -- Line: 148; upvalues: u19 (upval), u30 (upval), u14 (upval)
                if u19 == 0 then
                    u30(u14[#u14])
                    return
                end

                u30(u14[1])

                local v1 = #u14

                for i = 2, v1 do
                    task.wait(u19)
                    u30(u14[i])
                end
            end)
            return function() -- Line: 162; upvalues: u2 (val)
                task.cancel(u2)
            end
        end,
        v2
    )

    return v1
end