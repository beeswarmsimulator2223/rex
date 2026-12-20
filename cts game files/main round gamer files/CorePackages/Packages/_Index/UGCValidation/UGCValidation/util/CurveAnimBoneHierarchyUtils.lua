-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.CurveAnimBoneHierarchyUtils
-- Decompile time: 2.28 ms

local Parent_2 = script.Parent.Parent
local R15plusUtils = require(Parent_2.util.R15plusUtils)
local u7 = {}
local u8 = {"Head", "UpperTorso", "LeftFoot", "RightFoot", "LeftHand", "RightHand"}
local u15 = nil
local u16 = nil
local u17 = nil

local function ensureCaches() -- Line: 14; upvalues: u17 (ref), u8 (val), R15plusUtils (val), u15 (ref), u16 (ref)
    local traverse

    if u17 then
        return
    end

    local u1 = {}
    local u2 = {}
    local u3 = {}

    function traverse(a1, a2, a3)
        -- Line: 23
        -- upvalues: u1 (val), u2 (val), u3 (val), traverse (val)
        -- types: a2: string?, a3: string
        local v1 = nil
        local v2 = nil
        local v3, v4 = a2, a3

        for i, j in a1, v1, v2 do
            if j.ClassName == "Bone" then
                u1[i] = true

                if v3 ~= nil then
                    if not u3[v3] then
                        u3[v3] = {}
                    end

                    table.insert(u3[v3], i)
                else
                    if not u2[v4] then
                        u2[v4] = {}
                    end

                    table.insert(u2[v4], i)
                end

                if j._children then
                    traverse(j._children, i, v4)
                end
            end
        end
    end

    for i, j in u8 do
        traverse(R15plusUtils.getAvatarBoneSchema(j), nil, j)
    end

    u15 = u2
    u16 = u3
    u17 = u1
end

function u7.hasBoneFolders(a1) -- Line: 59; upvalues: u7 (val); types: a1: userdata
    for i, j in a1:GetDescendants() do
        if j:IsA("Folder") and u7.isBoneFolderName(j.Name) then
            return true
        end
    end

    return false
end

function u7.isBoneFolderName(a1) -- Line: 68; upvalues: ensureCaches (val), u17 (ref); types: a1: string
    ensureCaches()
    return u17[a1] == true
end

function u7.getRootBoneNamesForBodyPart(a1) -- Line: 73; upvalues: ensureCaches (val), u15 (ref); types: a1: string
    ensureCaches()
    return u15[a1] or {}
end

function u7.getChildBoneNames(a1) -- Line: 78; upvalues: ensureCaches (val), u16 (ref); types: a1: string
    ensureCaches()
    return u16[a1] or {}
end

return u7