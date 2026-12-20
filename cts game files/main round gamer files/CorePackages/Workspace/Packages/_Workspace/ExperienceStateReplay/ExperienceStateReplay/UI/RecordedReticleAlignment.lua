-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.RecordedReticleAlignment
-- Decompile time: 21.20 ms

local Players = game:GetService("Players")
local AimAlignmentProbe = require(script.Parent.AimAlignmentProbe)
local FFlagExperienceStateReplayRecordedViewportEvent = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayRecordedViewportEvent)
local v1 = {}

local function translatedPosition(a1, a2) -- Line: 16; types: a1: Vector2, a2: userdata
    return UDim2.new(a1.X.Scale, a1.X.Offset + math.round(a2.X), a1.Y.Scale, a1.Y.Offset + math.round(a2.Y))
end

local function isEnabledScreenGuiDescendant(a1, a2) -- Line: 25; types: a1: userdata, a2: userdata
    local Parent = a1.Parent

    while Parent ~= nil do
        if Parent == a2 then
            break
        end

        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        if Parent:IsA("ScreenGui") then
            return Parent.Enabled
        end

        if not Parent:IsA("BillboardGui") and not Parent:IsA("SurfaceGui") then
            Parent = Parent.Parent
            continue
        end

        return false
    end

    return false
end

local function isWeaponCrosshair(a1, a2) -- Line: 42; types: a1: userdata, a2: userdata
    if string.lower(a1.Name) ~= "crosshair" then
        return false
    end

    local Parent = a1.Parent

    while Parent ~= nil do
        if Parent == a2 then
            break
        end

        if Parent.Name == "Mouse" then
            return true
        end

        Parent = Parent.Parent
    end

    return false
end

local function discover(a1, a2, a3)
    -- Line: 56
    -- upvalues: isEnabledScreenGuiDescendant (val), isWeaponCrosshair (val), AimAlignmentProbe (val)
    -- types: a1: userdata, a2: userdata?, a3: userdata
    local AbsoluteSize, Parent, v1, v2, v3, v4, v5, v6, v7
    local v8 = {}
    local v9 = {}
    local v10 = {}
    local v11, v12, v13 = a1, a2, a3

    for i, j in a1:GetDescendants() do
        if j:IsA("GuiObject") and j.Visible and isEnabledScreenGuiDescendant(j, v11) then
            AbsoluteSize = j.AbsoluteSize
            v1 = isWeaponCrosshair(j, v11)
            v2 = if not v1 then 128 else 256

            if 0 < AbsoluteSize.X
                and 0 < AbsoluteSize.Y
                and AbsoluteSize.X <= v2
                and AbsoluteSize.Y <= v2 then
                v3 = j.AbsolutePosition + AbsoluteSize / 2
                v4 = false

                if v12 ~= nil then
                    v4 = false

                    if (math.abs(v3.X - v12.X)) <= 8 then
                        v4 = (math.abs(v3.Y - v12.Y)) <= 8
                    end
                end

                v5 = false

                if (math.abs(v3.X - v13.X)) <= 128 then
                    v5 = (math.abs(v3.Y - v13.Y)) <= 128
                end

                v6 = false

                if v12 ~= nil then
                    v6 = false

                    if (math.abs(v3.X - v12.X)) <= 128 then
                        v6 = (math.abs(v3.Y - v12.Y)) <= 128
                    end
                end

                v7 = v1

                if v7 then
                    v7 = false

                    if 0 <= v3.X then
                        v7 = false

                        if 0 <= v3.Y then
                            v7 = false

                            if v3.X <= v13.X * 2 then
                                v7 = v3.Y <= v13.Y * 2
                            end
                        end
                    end
                end

                if not AimAlignmentProbe.isAimName(j.Name) then
                    if v4 then
                        table.insert(v9, j)

                        v10[j] = v3
                    end
                elseif v5 or v6 or v7 then
                    table.insert(v8, j)

                    v10[j] = v3
                elseif v4 then
                    table.insert(v9, j)

                    v10[j] = v3
                end
            end
        end
    end

    local v14 = if not (#v8 > 0) then v9 else v8
    local v15 = {}

    for k, n in v14 do
        v15[n] = true
    end

    local v16 = {}
    local v17 = nil
    local v18 = nil

    for m, i5 in v14, v17, v18 do
        Parent = i5.Parent
        v4 = false

        while Parent ~= nil do
            if Parent == v11 then
                break
            end

            if v15[Parent] then
                v4 = true
                break
            end

            Parent = Parent.Parent
        end

        if not v4 then
            table.insert(v16, i5)
        end
    end

    return v16, #v8 > 0, v10
end

function v1.create(a1)
    -- Line: 125
    -- upvalues: Players (val), FFlagExperienceStateReplayRecordedViewportEvent (val)
    -- upvalues: isEnabledScreenGuiDescendant (val), discover (val)
    local u1 = {}
    local u2 = {}
    local u3 = 0
    local u5 = a1

    if not u5 then
        function u5() -- Line: 130; upvalues: Players (upval)
            local LocalPlayer = Players.LocalPlayer
            return LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
        end
    end

    local function clear() -- Line: 135; upvalues: u1 (ref), u2 (ref), u3 (ref)
        for i, j in u1 do
            if j.object.Parent ~= nil and j.object.Position == j.applied then
                j.object.Position = j.base
            end
        end

        u1 = {}
        u2 = {}
        u3 = 0
    end

    return {
        step = function(a1, a2, a3)
            -- Line: 147
            -- upvalues: clear (val), FFlagExperienceStateReplayRecordedViewportEvent (upval), u5 (val), u3 (ref)
            -- upvalues: u1 (ref), isEnabledScreenGuiDescendant (upval), u2 (ref), discover (upval)
            -- types: a1: userdata?, a2: userdata?, a3: userdata?
            if a1 == nil then
                clear()
                return
            end

            local ViewportSize = a1.ViewportSize
            local Attribute = if not a2 then nil else a2:GetAttribute("DMCTRecordedViewportSize")

            if typeof(Attribute) ~= "Vector2" and a1.GetAttribute then
                Attribute = a1:GetAttribute("DMCTRecordedViewportSize")
            end

            if FFlagExperienceStateReplayRecordedViewportEvent then
                Attribute = a3
            end

            if not (ViewportSize.X < 16) and not (ViewportSize.Y < 16) then
                local Position, Scale, base, new, v1, v2, v3, v4, v5, v6
                local v7 = false

                if typeof(Attribute) == "Vector2" then
                    v7 = false

                    if 16 <= Attribute.X then
                        v7 = 16 <= Attribute.Y
                    end
                end

                local zero = if not v7 then Vector2.zero else (ViewportSize - Attribute) / 2
                local v8 = u5()

                if v8 == nil then
                    clear()
                    return
                end

                u3 = u3 + 1
                local v9 = false

                for i = #u1, 1, -1 do
                    v3 = u1[i]

                    if not v3.object:IsDescendantOf(v8)
                        or not v3.object.Visible
                        or not isEnabledScreenGuiDescendant(v3.object, v8) then
                        if v3.object.Parent ~= nil
                            and v3.object.Position == v3.applied then
                            v3.object.Position = v3.base
                        end

                        print("[AIMALIGN] deselecting " .. v3.object:GetFullName())
                        table.remove(u1, i)

                        v9 = true
                    end
                end

                if v9 then
                    u2 = {}
                end

                if #u1 == 0 then
                    local v10, v11

                    if v9 then
                        v6, v1, v2 = discover(v8, if not v7 then nil else Attribute / 2, ViewportSize / 2)
                        v3 = {}
                        v10 = nil
                        v11 = nil

                        for j, k in v6, v10, v11 do
                            if v1 then
                                v5 = {
                                    object = k,
                                    base = k.Position,
                                    applied = k.Position,
                                    offset = if not v1 then nil else ViewportSize / 2 - v2[k],
                                }
                                table.insert(u1, v5)
                                print("[AIMALIGN] centering " .. k:GetFullName())
                            elseif not u2[k] then
                                v3[k] = true
                            else
                                v5 = {
                                    object = k,
                                    base = k.Position,
                                    applied = k.Position,
                                    offset = if not v1 then nil else ViewportSize / 2 - v2[k],
                                }
                                table.insert(u1, v5)
                                print("[AIMALIGN] centering " .. k:GetFullName())
                            end
                        end

                        u2 = v3
                    elseif u3 % 60 == 1 then
                        v6, v1, v2 = discover(v8, if not v7 then nil else Attribute / 2, ViewportSize / 2)
                        v3 = {}
                        v10 = nil
                        v11 = nil

                        for n, m in v6, v10, v11 do
                            if v1 then
                                v5 = {
                                    object = m,
                                    base = m.Position,
                                    applied = m.Position,
                                    offset = if not v1 then nil else ViewportSize / 2 - v2[m],
                                }
                                table.insert(u1, v5)
                                print("[AIMALIGN] centering " .. m:GetFullName())
                            elseif not u2[m] then
                                v3[m] = true
                            else
                                v5 = {
                                    object = m,
                                    base = m.Position,
                                    applied = m.Position,
                                    offset = if not v1 then nil else ViewportSize / 2 - v2[m],
                                }
                                table.insert(u1, v5)
                                print("[AIMALIGN] centering " .. m:GetFullName())
                            end
                        end

                        u2 = v3
                    end
                end

                v6 = u1
                v1 = nil
                v2 = nil

                for i5, i6 in v6, v1, v2 do
                    Position = i6.object.Position

                    if Position ~= i6.applied then
                        i6.base = Position
                    end

                    base = i6.base
                    v4 = i6.offset or zero
                    new = UDim2.new
                    Scale = base.X.Scale
                    v5 = base.X.Offset + math.round(v4.X)
                    i6.applied = new(Scale, v5, base.Y.Scale, base.Y.Offset + math.round(v4.Y))
                    i6.object.Position = i6.applied
                end

                if u3 % 300 == 1 then
                    v6 = #u1

                    if v6 > 0 then
                        v6 = u1[1]
                        print("[AIMALIGN] active=" .. (v6.object:GetFullName()) .. " applied=" .. (tostring(v6.applied)) .. " absolute=" .. tostring(v6.object.AbsolutePosition))
                    end
                end

                return
            end

            clear()
        end,
        clear = clear,
    }
end

return v1