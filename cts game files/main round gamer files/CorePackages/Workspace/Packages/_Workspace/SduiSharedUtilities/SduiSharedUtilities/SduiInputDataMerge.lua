-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiInputDataMerge
-- Decompile time: 10.43 ms

local mergeInto
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local FFlagLuaAppEnableSduiHomePage = require(Parent.SharedFlags).FFlagLuaAppEnableSduiHomePage

require(SduiSharedUtilities.SduiIntegrationTypes)

local v1 = {}

local function isArrayLike(a1) -- Line: 19
    local v1 = false

    if typeof(a1) == "table" then
        v1 = #a1 > 0
    end

    return v1
end

local function shallowAssignFromNew(a1, a2) -- Line: 23; types: a1: table, a2: table
    for i, j in a2 do
        a1[i] = j
    end
end

local function appendArray(a1, a2) -- Line: 29; types: a1: table, a2: table
    for i, j in a2 do
        table.insert(a1, j)
    end
end

function mergeInto(a1, a2, a3, a4)
    -- Line: 35
    -- upvalues: FFlagLuaAppEnableSduiHomePage (val), mergeInto (val)
    -- types: a1: table, a2: table, a4: table
    local v1, v2
    local v3 = nil
    local v4 = nil
    local v5, v6, v7 = a4, a3, a1

    for i, j in a2, v3, v4 do
        if typeof(j) ~= "table" then
            v7[i] = j
        else
            table.insert(v5, (tostring(i)))

            v2 = if not v6 then nil else v6(v5, j, v7[i])

            if not FFlagLuaAppEnableSduiHomePage then
                if v2 == "replace" then
                    v7[i] = j
                elseif v2 ~= "merge" then
                    if v2 ~= "append" then
                        if v7[i] == nil then
                            v7[i] = {}
                        end

                        v1 = false

                        if typeof(j) == "table" then
                            v1 = #j > 0
                        end

                        if not v1 then
                            mergeInto(v7[i], j, v6, v5)
                        else
                            v1 = v7[i]

                            for k, n in j do
                                table.insert(v1, n)
                            end
                        end
                    elseif v7[i] ~= nil then
                        v1 = false

                        if typeof(j) == "table" then
                            v1 = #j > 0
                        end

                        if not v1 then
                            v1 = v7[i]

                            for m, i5 in j do
                                v1[m] = i5
                            end
                        else
                            v1 = v7[i]

                            for i6, i7 in j do
                                table.insert(v1, i7)
                            end
                        end
                    else
                        v7[i] = j
                    end
                elseif v7[i] ~= nil then
                    v1 = v7[i]

                    for i8, i9 in j do
                        v1[i8] = i9
                    end
                else
                    v7[i] = j
                end
            elseif v2 ~= "preserve" then
                if v2 == "replace" then
                    v7[i] = j
                elseif v2 ~= "merge" then
                    if v2 ~= "append" then
                        if v7[i] == nil then
                            v7[i] = {}
                        end

                        v1 = false

                        if typeof(j) == "table" then
                            v1 = #j > 0
                        end

                        if not v1 then
                            mergeInto(v7[i], j, v6, v5)
                        else
                            v1 = v7[i]

                            for i10, i11 in j do
                                table.insert(v1, i11)
                            end
                        end
                    elseif v7[i] ~= nil then
                        v1 = false

                        if typeof(j) == "table" then
                            v1 = #j > 0
                        end

                        if not v1 then
                            v1 = v7[i]

                            for i12, i13 in j do
                                v1[i12] = i13
                            end
                        else
                            v1 = v7[i]

                            for i14, i15 in j do
                                table.insert(v1, i15)
                            end
                        end
                    else
                        v7[i] = j
                    end
                elseif v7[i] ~= nil then
                    v1 = v7[i]

                    for i16, i17 in j do
                        v1[i16] = i17
                    end
                else
                    v7[i] = j
                end
            end

            table.remove(v5)
        end
    end
end

function v1.merge(a1, a2, a3) -- Line: 87; upvalues: mergeInto (val); types: a1: table, a2: table
    local v1 = table.clone(a1)
    mergeInto(
        v1,
        a2,
        a3,
        {}
    )

    return v1
end

return v1