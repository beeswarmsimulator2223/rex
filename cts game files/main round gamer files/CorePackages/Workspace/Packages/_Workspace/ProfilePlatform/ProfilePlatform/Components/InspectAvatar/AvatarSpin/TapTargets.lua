-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.AvatarSpin.TapTargets
-- Decompile time: 15.17 ms

require(script.Parent.CalloutLayout)
require(script.Parent.ItemAnchors)

local ItemVisibility = require(script.Parent.ItemVisibility)
require(script.Parent.PinSeparation)

local ViewportProjection = require(script.Parent.ViewportProjection)

local function coversPart(a1, a2, a3) -- Line: 22; types: a2: userdata, a3: vector
    local covers = a1.covers
    local v1 = true

    if a1.part ~= a2 then
        v1 = false

        if covers ~= nil then
            v1 = false

            if covers[a2.Name] == true then
                v1 = a2.Parent == a1.part.Parent
            end
        end
    end

    if not v1 then
        return false
    end

    return not a1.frontOnly or a2.CFrame:PointToObjectSpace(a3).Z <= 0
end

local u26 = {PIN_HIT_SIZE = 28}

function u26.isOverPinOrCard(a1, a2, a3) -- Line: 38; upvalues: u26 (val); types: a1: userdata, a2: table, a3: table
    local X_3, Y_3

    for i, j in a2 do
        X_3 = a1.X

        if j.x <= X_3 and a1.X <= j.x + j.width then
            Y_3 = a1.Y

            if j.y <= Y_3 and a1.Y <= j.y + j.height then
                return true
            end
        end
    end

    local v1 = u26.PIN_HIT_SIZE / 2

    for k, n in a3 do
        if 0 < n.opacity
            and math.abs(a1.X - n.position.X) <= v1
            and math.abs(a1.Y - n.position.Y) <= v1 then
            return true
        end
    end

    return false
end

function u26.findTappedItem(a1, a2, a3, a4)
    -- Line: 65
    -- upvalues: ViewportProjection (val), ItemVisibility (val)
    -- types: a1: table, a2: table, a3: userdata, a4: table?
    local AbsoluteSize = a1.viewportFrame.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
        local Position_2, covers, itemId, target, v1, v2, v3, v4, v5, v6, v7
        local camera = a1.camera
        local v8 = ViewportProjection.viewportToRay(camera.CFrame, camera.FieldOfView, AbsoluteSize, a3)
        local v9 = ItemVisibility.visibleCharacterParams(a1.worldModel, a1.character)
        local v10 = a1.worldModel:Raycast(camera.CFrame.Position, v8 * 200, v9)

        if not v10 then
            return nil
        end

        local Instance = v10.Instance

        local function isPinShown(a1) -- Line: 84; upvalues: a4 (val); types: a1: string
            local v1 = if not a4 then nil else a4[a1]
            local v2 = false

            if v1 ~= nil then
                v2 = 0 < v1.opacity
            end

            return v2
        end

        local itemId_2 = nil
        local v11 = 0
        local v12 = nil
        local v13 = nil

        for i, j in a2, v12, v13 do
            v1 = nil
            v2 = nil

            for k, n in j.anchors, v1, v2 do
                target = n.target
                v3 = 0

                if target == n.part then
                    if Instance:IsA("BasePart") then
                        Position_2 = v10.Position
                        covers = n.covers
                        v7 = true

                        if n.part ~= Instance then
                            v7 = false

                            if covers ~= nil then
                                v7 = false

                                if covers[Instance.Name] == true then
                                    v7 = Instance.Parent == n.part.Parent
                                end
                            end
                        end

                        v4 = if v7 then
                            not n.frontOnly
                                or Instance.CFrame:PointToObjectSpace(Position_2).Z <= 0
                        else
                            false

                        if v4 then
                            v4 = target:IsA("Accessory") and n.part.Name ~= "Head"
                            v3 = if not v4 then 1 else 2
                        end
                    end
                elseif Instance == target or Instance:IsDescendantOf(target) then
                    v3 = 3
                elseif Instance:IsA("BasePart") then
                    Position_2 = v10.Position
                    covers = n.covers
                    v7 = true

                    if n.part ~= Instance then
                        v7 = false

                        if covers ~= nil then
                            v7 = false

                            if covers[Instance.Name] == true then
                                v7 = Instance.Parent == n.part.Parent
                            end
                        end
                    end

                    v4 = if v7 then
                        not n.frontOnly
                            or Instance.CFrame:PointToObjectSpace(Position_2).Z <= 0
                    else
                        false

                    if v4 then
                        v4 = target:IsA("Accessory") and n.part.Name ~= "Head"
                        v3 = if not v4 then 1 else 2
                    end
                end

                v4 = false

                if v3 > 0 then
                    v4 = false

                    if v3 == v11 then
                        itemId = j.itemId
                        v6 = if not a4 then nil else a4[itemId]
                        v4 = false

                        if v6 ~= nil then
                            v4 = 0 < v6.opacity
                        end

                        if v4 then
                            v5 = false

                            if itemId_2 ~= nil then
                                v7 = if not a4 then nil else a4[itemId_2]
                                v5 = false

                                if v7 ~= nil then
                                    v5 = 0 < v7.opacity
                                end
                            end

                            v4 = not v5
                        end
                    end
                end

                if v11 < v3 or v4 then
                    itemId_2 = j.itemId
                    v11 = v3
                end
            end
        end

        return itemId_2
    end

    return nil
end

return u26