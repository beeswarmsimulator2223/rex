-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders.Snapshot3D.snapshotHeader
-- Decompile time: 4.04 ms

local function typeError(a1, a2, a3) -- Line: 38; types: a1: string, a2: string
    error((("Snapshot3D: SnapshotHeader.%* must be a %*, got %*"):format(a1, a2, (typeof(a3)))))
end

local function isFinite(a1) -- Line: 42; types: a1: number
    local v1 = false

    if a1 == a1 then
        v1 = math.abs(a1) ~= (1 / 0)
    end

    return v1
end

local function isFiniteCFrame(a1) -- Line: 46; types: a1: userdata
    local v1
    local v2 = {a1:GetComponents()}
    local v3 = nil
    local v4 = nil

    for i, j in v2, v3, v4 do
        v1 = false

        if j == j then
            v1 = math.abs(j) ~= (1 / 0)
        end

        if not v1 then
            return false
        end
    end

    return true
end

local function finiteError(a1, a2) -- Line: 55; types: a1: string
    error((("Snapshot3D: SnapshotHeader.%* must be finite, got %*"):format(a1, a2)))
end

return {
    HEADER_NAME = "SnapshotHeader",
    isHeader = function(a1) -- Line: 34; types: a1: userdata
        local v1 = false

        if a1.Name == "SnapshotHeader" then
            v1 = a1:IsA("Configuration")
        end

        return v1
    end,
    read = function(a1)
        -- Line: 59
        -- upvalues: typeError (val), finiteError (val), isFiniteCFrame (val)
        -- types: a1: userdata
        local Attribute = a1:GetAttribute("PresentationOrigin")

        if typeof(Attribute) ~= "Vector3" then
            return typeError("PresentationOrigin", "Vector3", Attribute)
        end

        local X = Attribute.X
        local v1 = false

        if X == X then
            v1 = math.abs(X) ~= (1 / 0)
        end

        if v1 then
            local Y = Attribute.Y
            v1 = false

            if Y == Y then
                v1 = math.abs(Y) ~= (1 / 0)
            end

            if v1 then
                local Z = Attribute.Z
                v1 = false

                if Z == Z then
                    v1 = math.abs(Z) ~= (1 / 0)
                end

                if v1 then
                    local Attribute_2 = a1:GetAttribute("SelectionCameraCFrame")

                    if typeof(Attribute_2) ~= "CFrame" then
                        return typeError("SelectionCameraCFrame", "CFrame", Attribute_2)
                    end

                    if not isFiniteCFrame(Attribute_2) then
                        return finiteError("SelectionCameraCFrame", Attribute_2)
                    end

                    local Attribute_3 = a1:GetAttribute("SelectionFovDeg")

                    if typeof(Attribute_3) ~= "number" then
                        return typeError("SelectionFovDeg", "number", Attribute_3)
                    end

                    if not (Attribute_3 >= 1) or not (Attribute_3 <= 120) then
                        error((("Snapshot3D: SnapshotHeader.SelectionFovDeg must be between %* and %*, got %*"):format(1, 120, Attribute_3)))
                    end

                    return {
                        presentationOrigin = Attribute,
                        cameraCFrame = Attribute_2,
                        fieldOfView = Attribute_3,
                    }
                end
            end
        end

        return finiteError("PresentationOrigin", Attribute)
    end,
}