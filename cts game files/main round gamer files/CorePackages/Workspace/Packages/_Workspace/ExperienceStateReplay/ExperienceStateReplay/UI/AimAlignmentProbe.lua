-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.AimAlignmentProbe
-- Decompile time: 36.98 ms

local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local FFlagExperienceStateReplayRecordedViewportEvent = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayRecordedViewportEvent)
local u17 = {}

local function hasSightWord(a1) -- Line: 14; types: a1: string
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = string.lower(a1)
    local v9 = 1
    local v10 = a1

    while true do
        v1, v2 = string.find(v8, "sight", v9, true)

        if v1 == nil or v2 == nil then
            break
        end

        v3 = if not (v1 > 1) then "" else string.sub(v10, v1 - 1, v1 - 1)
        v4 = string.sub(v10, v1, v1)
        v5 = string.sub(v10, v2 + 1, v2 + 1)

        if v5 == "s" then
            v5 = string.sub(v10, v2 + 2, v2 + 2)
        end

        v6 = true

        if v3 ~= "" then
            v6 = true

            if string.match(v3, "%l") ~= nil then
                v6 = v4 == "S"
            end
        end

        v7 = true

        if v5 ~= "" then
            v7 = string.match(v5, "%l") == nil
        end

        if v6 and v7 then
            return true
        end

        v9 = v1 + 1
    end

    return false
end

function u17.isAimName(a1) -- Line: 37; upvalues: hasSightWord (val); types: a1: string
    local v1 = string.lower(a1)
    local v2 = true

    if string.find(v1, "crosshair", 1, true) == nil then
        v2 = true

        if string.find(v1, "reticle", 1, true) == nil then
            v2 = hasSightWord(a1)
        end
    end

    return v2
end

function u17.offsetFromViewportCenter(a1, a2, a3) -- Line: 44; types: a1: userdata, a2: userdata, a3: userdata
    return a1 + a2 / 2 - a3 / 2
end

local function firstHiddenAncestor(a1, a2) -- Line: 48; types: a1: userdata, a2: userdata
    local Parent = a1.Parent

    while Parent ~= nil do
        if Parent == a2 then
            break
        end

        if Parent:IsA("GuiObject") and not Parent.Visible then
            return Parent
        end

        if Parent:IsA("ScreenGui") and not Parent.Enabled then
            return Parent
        end

        Parent = Parent.Parent
    end

    return nil
end

function u17.sample(a1, a2, a3)
    -- Line: 62
    -- upvalues: FFlagExperienceStateReplayRecordedViewportEvent (val), GuiService (val), Players (val)
    -- upvalues: firstHiddenAncestor (val), u17 (val)
    -- types: a1: userdata?, a2: userdata?, a3: userdata?
    if a1 == nil then
        return
    end

    local ViewportSize = a1.ViewportSize

    if not (ViewportSize.X < 16) and not (ViewportSize.Y < 16) then
        local FullName_2, FullName_4, Parent, X, X_2, X_9, Y, Y_2, Y_3, _print_4, err, format_5, success, v1, v2, v3,
            v4, v5, v6, v7, v8, v9, v10, v11, v12
        local Attribute = if a2 == nil then nil else a2:GetAttribute("DMCTRecordedViewportSize")

        if typeof(Attribute) ~= "Vector2" and a1.GetAttribute then
            Attribute = a1:GetAttribute("DMCTRecordedViewportSize")
        end

        if FFlagExperienceStateReplayRecordedViewportEvent then
            Attribute = a3
        end

        if typeof(Attribute) ~= "Vector2" then
            Attribute = Vector2.new(0, 0)
        end

        print(string.format("[AIMALIGN] renderViewport=%.0fx%.0f recordedViewport=%.0fx%.0f recordedCameraPresent=%s", ViewportSize.X, ViewportSize.Y, Attribute.X, Attribute.Y, (tostring(a2 ~= nil))))

        local GuiInset, GuiInset_2 = GuiService:GetGuiInset()
        print(string.format("[AIMALIGN] guiInset topLeft=%s bottomRight=%s", tostring(GuiInset), (tostring(GuiInset_2))))

        local LocalPlayer = Players.LocalPlayer
        local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if PlayerGui == nil then
            print("[AIMALIGN] PlayerGui unavailable")
            return
        end

        local v13 = 0
        local v14 = 0
        local v15 = {}

        for i, j in PlayerGui:GetChildren() do
            if j:IsA("ScreenGui") then
                v14 = v14 + 1

                if v14 <= 12 then
                    print(string.format("[AIMALIGN] screenGui=%s enabled=%s ignoreInset=%s", j:GetFullName(), tostring(j.Enabled), (tostring(j.IgnoreGuiInset))))
                end
            end
        end

        print("[AIMALIGN] screenGuiCount=" .. tostring(v14))

        for k, n in PlayerGui:GetDescendants() do
            if n:IsA("GuiObject") then
                success, err, v2 = pcall(function() -- Line: 132; upvalues: n (val)
                    return n.AbsolutePosition, n.AbsoluteSize
                end)

                if success and err ~= nil and v2 ~= nil then
                    v3 = err + v2 / 2
                    v4 = firstHiddenAncestor(n, PlayerGui)

                    if n.Visible
                        and v4 == nil
                        and 0 < v2.X
                        and 0 < v2.Y
                        and v2.X <= 128
                        and v2.Y <= 128
                        and (math.abs(v3.X - ViewportSize.X / 2)) <= 160
                        and (math.abs(v3.Y - ViewportSize.Y / 2)) <= 100 then
                        table.insert(
                            v15,
                            {
                                object = n,
                                center = v3,
                                size = v2,
                                distance = (v3 - ViewportSize / 2).Magnitude,
                            }
                        )
                    end

                    v5 = false

                    if 16 < Attribute.X then
                        v5 = false

                        if 16 < Attribute.Y then
                            v5 = false

                            if 0 < v2.X then
                                v5 = false

                                if 0 < v2.Y then
                                    v5 = false

                                    if v2.X <= 128 then
                                        v5 = false

                                        if v2.Y <= 128 then
                                            v5 = false

                                            if (math.abs(v3.X - Attribute.X / 2)) <= 8 then
                                                v5 = (math.abs(v3.Y - Attribute.Y / 2)) <= 8
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end

                    v6 = u17.isAimName(n.Name) or v5

                    if v6 then
                        v13 = v13 + 1
                    end

                    if v6 and v13 <= 12 then
                        v7 = u17.offsetFromViewportCenter(err, v2, ViewportSize)
                        Parent = n.Parent
                        v8 = if not Parent or not Parent:IsA("GuiObject") then
                            ""
                        else
                            string.format(" pos=%s size=%s", tostring(Parent.AbsolutePosition), (tostring(Parent.AbsoluteSize)))
                        _print_4 = print
                        format_5 = string.format
                        FullName_2 = n:GetFullName()
                        v9 = tostring(v5)
                        v10 = tostring(n.Visible)
                        X_9 = err.X
                        Y = err.Y
                        X = v2.X
                        Y_2 = v2.Y
                        X_2 = v7.X
                        Y_3 = v7.Y
                        v11 = tostring(n.Position)
                        v12 = tostring(n.AnchorPoint)
                        FullName_4 = if not Parent then "nil" else Parent:GetFullName()

                        _print_4(format_5("[AIMALIGN] candidate=%s nearRecordedCenter=%s visible=%s hiddenAncestor=%s pos=(%.1f,%.1f) size=(%.1f,%.1f) centerOffset=(%.1f,%.1f) authored=%s anchor=%s parent=%s%s", FullName_2, v9, v10, if not v4 then "none" else v4:GetFullName(), X_9, Y, X, Y_2, X_2, Y_3, v11, v12, FullName_4, v8))
                    end
                end
            end
        end

        print("[AIMALIGN] candidateCount=" .. tostring(v13))

        table.sort(
            v15,
            function(a1, a2) -- Line: 201
                return a1.distance < a2.distance
            end
        )

        for m = 1, (math.min(#v15, 12)) do
            v1 = v15[m]
            print(string.format("[AIMALIGN] nearCenterVisible=%s class=%s center=(%.1f,%.1f) size=(%.1f,%.1f) parent=%s", v1.object:GetFullName(), v1.object.ClassName, v1.center.X, v1.center.Y, v1.size.X, v1.size.Y, v1.object.Parent:GetFullName()))
        end
    end
end

return u17