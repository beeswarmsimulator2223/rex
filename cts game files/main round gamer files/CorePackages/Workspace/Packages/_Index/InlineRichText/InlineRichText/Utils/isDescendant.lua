-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Utils.isDescendant
-- Decompile time: 2.57 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local u13 = (require(InlineRichText.Logger)):new(script.Name)
local Cryo = require(Parent.Cryo)
local u17 = {}

local function getMemoKey(a1, a2) -- Line: 25; types: a1: string, a2: string
    return (("$%*___$%*"):format(a1, a2))
end

local function getMemo(a1, a2, a3) -- Line: 29; upvalues: u17 (val); types: a1: string, a2: string, a3: string
    local v1 = ("$%*___$%*"):format(a2, a3)
    return u17[a1][v1]
end

local function setMemo(a1, a2, a3, a4)
    -- Line: 35
    -- upvalues: u17 (val)
    -- types: a1: string, a2: string, a3: string, a4: boolean
    local v1 = ("$%*___$%*"):format(a2, a3)
    u17[a1][v1] = a4
end

return function(a1, a2, a3, a4)
    -- Line: 40
    -- upvalues: u17 (val), u13 (val), Cryo (val)
    -- types: a1: table, a2: string, a3: string, a4: string
    local dfs

    if not u17[a2] then
        u17[a2] = {}
    end

    local u8 = {}

    function dfs(a1_2)
        -- Line: 46
        -- upvalues: u8 (val), a2 (val), a4 (val), u17 (upval), a1 (val), u13 (upval), Cryo (upval), dfs (val)
        -- types: a1_2: string
        local v1, v2
        u8[a1_2] = true
        local v3 = ("$%*___$%*"):format(a1_2, a4)
        local v4 = u17[a2][v3]

        if v4 ~= nil then
            return v4
        end

        local u15 = a1[a1_2]

        if not u15 then
            u13:error((("Node %* not found in graph"):format(a1_2)))

            v1 = ("$%*___$%*"):format(a1_2, a4)
            v2 = u17[a2]
            v2[v1] = false

            return false
        end

        if u15.children[a4] then
            v1 = ("$%*___$%*"):format(a1_2, a4)
            v2 = u17[a2]
            v2[v1] = true

            return true
        end

        v3 = false

        for i, j in (Cryo.List.filter(
            Cryo.Dictionary.keys(u15.children),
            function(a1) -- Line: 64; upvalues: u8 (upval), u15 (val)
                if not u8[a1] then
                    if u15.children[a1] then
                        return true
                    end
                end

                return false
            end
        )) do
            if dfs(j) then
                v3 = true
                break
            end
        end

        local v5 = ("$%*___$%*"):format(a1_2, a4)
        u17[a2][v5] = v3

        return v3
    end

    return (dfs(a3))
end