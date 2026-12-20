-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.parseSceneAsset
-- Decompile time: 4.39 ms

local readValue
require(script.Parent.Types)

function readValue(a1) -- Line: 29; upvalues: readValue (val); types: a1: userdata
    if a1:IsA("StringValue") then
        return a1.Value
    end

    if not a1:IsA("IntValue") and not a1:IsA("NumberValue") then
        local v1, v2

        if a1:IsA("BoolValue")
            or a1:IsA("Color3Value")
            or a1:IsA("Vector3Value")
            or a1:IsA("CFrameValue")
            or a1:IsA("ObjectValue") then
            return a1.Value
        end

        if not a1:IsA("Folder") then
            return nil
        end

        local Children = a1:GetChildren()
        local v3 = {}
        local v4 = #Children > 0
        local v5 = Children

        for i, j in v5 do
            v2 = tonumber(j.Name)

            if v2 ~= nil and not (v2 < 1) and v2 % 1 == 0 then
                table.insert(
                    v3,
                    {index = v2, child = j}
                )
                continue
            end

            v4 = false
            break
        end

        if not v4 then
            v5 = {}

            for k, n in Children do
                v5[n.Name] = (readValue(n))
            end

            return v5
        end

        table.sort(
            v3,
            function(a1, a2) -- Line: 61
                return a1.index < a2.index
            end
        )

        v5 = {}

        for m, i5 in v3 do
            v1 = readValue(i5.child)
            v5[m] = v1

            if v1 == nil then
                warn((("parseSceneAsset: %* is a %*, which holds no value this parser reads. Slot %* is empty."):format(i5.child:GetFullName(), i5.child.ClassName, m)))
            end
        end

        return v5
    end

    return a1.Value
end

local function findSceneFolder(a1) -- Line: 94; types: a1: userdata
    local MomentScene = a1:FindFirstChild("MomentScene")

    if MomentScene ~= nil then
        return MomentScene
    end

    if a1:FindFirstChild("Type") ~= nil or a1:FindFirstChild("Args") ~= nil then
        return a1
    end

    for i, j in a1:GetChildren() do
        if j:FindFirstChild("Type") == nil and j:FindFirstChild("Args") == nil then
            continue
        end

        return j
    end

    return a1
end

return function(a1) -- Line: 113; upvalues: findSceneFolder (val), readValue (val); types: a1: userdata
    local v1 = findSceneFolder(a1)
    local Value = nil
    local Type = if not v1 then nil else v1:FindFirstChild("Type")

    if Type ~= nil and Type:IsA("StringValue") then
        Value = Type.Value
    end

    local v2 = {}
    local Args = if not v1 then nil else v1:FindFirstChild("Args")

    if Args ~= nil then
        for i, j in Args:GetChildren() do
            v2[j.Name] = (readValue(j))
        end
    end

    return {type = Value, args = v2}
end