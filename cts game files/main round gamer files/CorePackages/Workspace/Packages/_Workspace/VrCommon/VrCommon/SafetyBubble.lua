-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.SafetyBubble
-- Decompile time: 20.08 ms

local Parent = (script:FindFirstAncestor("VrCommon")).Parent
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Players = game:GetService("Players")
local VRService = game:GetService("VRService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local u27 = {}
u27.__index = u27
local Create = require(Parent.AppCommonLib).Create
local FIntSafetyBubbleRadius = require(script.Parent.FIntSafetyBubbleRadius)
local u42 = require(script.Parent.FIntSafetyBubbleTransparencyPercent) * 0.01

function u27.new() -- Line: 26; upvalues: u27 (val), UserGameSettings (val), Create (val), RbxAnalyticsService (val)
    local u3 = setmetatable(
        {},
        u27
    )
    u3.subjects = {}
    u3.mode = UserGameSettings.VRSafetyBubbleMode
    u3.enabled = u3.mode ~= Enum.VRSafetyBubbleMode.Anyone
    u3.updateCadence = 0.2
    u3.Toggled = Create("BindableEvent")({Name = "SafetyBubbleToggled"})

    ;(UserGameSettings:GetPropertyChangedSignal("VRSafetyBubbleMode")):Connect(function()
        -- Line: 39
        -- upvalues: u3 (val), UserGameSettings (upval), RbxAnalyticsService (upval)
        u3.mode = UserGameSettings.VRSafetyBubbleMode
        local v1 = u3.mode ~= Enum.VRSafetyBubbleMode.Anyone

        if u3.enabled ~= v1 then
            u3.enabled = v1
            u3.Toggled:Fire()
            RbxAnalyticsService:ReportCounter("VR-SafetyBubble-" .. (if not v1 then "Off" else "On"))
        end
    end)

    return u3
end

function u27.ToggleEnabled(a1) -- Line: 54; upvalues: UserGameSettings (val)
    UserGameSettings.VRSafetyBubbleMode = a1.enabled and Enum.VRSafetyBubbleMode.Anyone
        or Enum.VRSafetyBubbleMode.NoOne
end

function u27:HasToolAncestor(a2) -- Line: 59
    if a2 ~= nil and a2.Parent ~= nil then
        return a2.Parent:IsA("Tool") or self:HasToolAncestor(a2.Parent)
    end

    return false
end

function u27:IsValidPartToModify(a2) -- Line: 66; types: self: table, a2: userdata
    if not a2:IsA("BasePart") and not a2:IsA("Decal") then
        return false
    end

    return not self:HasToolAncestor(a2)
end

function u27:CachePartsRecursive(a2, a3) -- Line: 73
    if a2 then
        if self:IsValidPartToModify(a2) then
            self.subjects[a3].cachedParts[a2] = true
            local v1 = self.subjects[a3]
            v1.transparencyDirty = true
        end

        for k, v in pairs(a2:GetChildren()) do
            self:CachePartsRecursive(v, a3)
        end
    end
end

function u27:TeardownTransparency(a2) -- Line: 85
    for k, v in pairs(self.subjects[a2].cachedParts) do
        k.LocalTransparencyModifier = 0
    end

    local v1 = self.subjects[a2]
    v1.cachedParts = {}
    v1 = self.subjects[a2]
    v1.transparencyDirty = true
    v1 = self.subjects[a2]
    v1.lastTransparency = nil

    if self.subjects[a2].descendantAddedConn then
        self.subjects[a2].descendantAddedConn:disconnect()

        v1 = self.subjects[a2]
        v1.descendantAddedConn = nil
    end

    if self.subjects[a2].descendantRemovingConn then
        self.subjects[a2].descendantRemovingConn:disconnect()

        v1 = self.subjects[a2]
        v1.descendantRemovingConn = nil
    end

    for k2, i in pairs(self.subjects[a2].toolDescendantAddedConns) do
        i:Disconnect()

        self.subjects[a2].toolDescendantAddedConns[k2] = nil
    end

    for k3, j in pairs(self.subjects[a2].toolDescendantRemovingConns) do
        j:Disconnect()

        self.subjects[a2].toolDescendantRemovingConns[k3] = nil
    end
end

function u27:GetSubjectIndex(a2) -- Line: 111
    local v1 = #self.subjects
    local v2 = 1

    while v2 <= v1 do
        if self.subjects[v2].character == a2 then
            return v2
        end

        v2 = v2 + 1
    end

    return 0
end

function u27:SubjectExists(a2) -- Line: 125
    return 0 < (self:GetSubjectIndex(a2))
end

function u27:SetupTransparency(a2) -- Line: 131
    local SubjectIndex = self:GetSubjectIndex(a2)

    if SubjectIndex == 0 then
        return
    end

    if self.subjects[SubjectIndex].descendantAddedConn then
        self.subjects[SubjectIndex].descendantAddedConn:disconnect()
    end

    local v1 = self.subjects[SubjectIndex]
    v1.descendantAddedConn = a2.DescendantAdded:Connect(function(a1)
        -- Line: 140
        -- upvalues: SubjectIndex (ref), self (val), a2 (val)
        SubjectIndex = self:GetSubjectIndex(a2)

        if SubjectIndex == 0 then
            return
        end

        if self:IsValidPartToModify(a1) then
            self.subjects[SubjectIndex].cachedParts[a1] = true
            local v1 = self.subjects[SubjectIndex]
            v1.transparencyDirty = true
        end
    end)

    if self.descendantRemovingConn then
        self.descendantRemovingConn:disconnect()
    end

    self.descendantRemovingConn = a2.DescendantRemoving:connect(function(a1)
        -- Line: 156
        -- upvalues: SubjectIndex (ref), self (val), a2 (val)
        SubjectIndex = self:GetSubjectIndex(a2)

        if SubjectIndex == 0 then
            return
        end

        if self.subjects[SubjectIndex] and self.subjects[SubjectIndex].cachedParts[a1] then
            self.subjects[SubjectIndex].cachedParts[a1] = nil
            a1.LocalTransparencyModifier = 0
        end
    end)
    self:CachePartsRecursive(a2, SubjectIndex)
end

function u27:AddSubject(a2) -- Line: 172
    local v1 = #self.subjects
    local v2 = 1

    while v2 <= v1 do
        if self.subjects[v2].character == a2 then
            return
        end

        v2 = v2 + 1
    end

    table.insert(
        self.subjects,
        {
            transparencyDirty = false,
            toolDescendantAddedConns = {},
            toolDescendantRemovingConns = {},
            cachedParts = {},
        }
    )

    self.subjects[v2].character = a2
    self:SetupTransparency(a2)
end

function u27.update(a1, a2)
    -- Line: 202
    -- upvalues: FIntSafetyBubbleRadius (val), VRService (val), Players (val), u42 (val)
    local v1
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    if not a1.enabled then
        if a1.subjects then
            v1 = #a1.subjects

            if v1 > 0 then
                v1 = #a1.subjects

                for n = 1, v1 do
                    a1:TeardownTransparency(n)
                end

                a1.subjects = {}
            end
        end

        return
    end

    v1 = math.max(FIntSafetyBubbleRadius * CurrentCamera.HeadScale, 0.1)
    local Character_3 = nil
    local v2 = v1 + 3
    local v3 = CurrentCamera.CFrame * (VRService:GetUserCFrame(Enum.UserCFrame.Head))
    a1.updateCadence = a1.updateCadence - a2

    if a1.updateCadence <= 0 then
        local BoundingBox, BoundingBox_2, SubjectIndex, v4
        a1.updateCadence = 0.2

        for k, v in pairs(Players:GetPlayers()) do
            if v.Character and v ~= Players.LocalPlayer then
                if a1.mode ~= Enum.VRSafetyBubbleMode.OnlyFriends then
                    if not a1:SubjectExists(v.Character) and v.Character then
                        BoundingBox, BoundingBox_2 = v.Character:GetBoundingBox()
                        v4 = (BoundingBox.Position - v3.Position).Magnitude
                            - BoundingBox_2.Z

                        if v4 < v2 then
                            v2 = v4
                            Character_3 = v.Character
                        end
                    end
                elseif Players.LocalPlayer:IsFriendsWithAsync(v.UserId) then
                    SubjectIndex = a1:GetSubjectIndex(v.Character)

                    if SubjectIndex > 0 then
                        a1:TeardownTransparency(SubjectIndex)
                        table.remove(a1.subjects, SubjectIndex)
                    end
                elseif not a1:SubjectExists(v.Character) and v.Character then
                    BoundingBox, BoundingBox_2 = v.Character:GetBoundingBox()
                    v4 = (BoundingBox.Position - v3.Position).Magnitude - BoundingBox_2.Z

                    if v4 < v2 then
                        v2 = v4
                        Character_3 = v.Character
                    end
                end
            end
        end

        if Character_3 then
            a1:AddSubject(Character_3)
        end
    end

    if a1.subjects and #a1.subjects ~= 0 then
        local BoundingBox_3, BoundingBox_4, BoundingBox_5, BoundingBox_6, Magnitude, Tool, character, v5, v6
        local v7 = #a1.subjects

        while v7 > 0 do
            BoundingBox_3, BoundingBox_4 = a1.subjects[v7].character:GetBoundingBox()
            v6 = (BoundingBox_3.Position - v3.Position).Magnitude - BoundingBox_4.Z

            if v1 * 2 < v6 then
                a1:TeardownTransparency(v7)
                table.remove(a1.subjects, v7)
            end

            v7 = v7 - 1
        end

        local v8 = #a1.subjects
        v7 = 1

        while v7 <= v8 do
            v5 = 0
            character = a1.subjects[v7].character

            if not character.PrimaryPart then
                BoundingBox_5, BoundingBox_6 = character:GetBoundingBox()
                Magnitude = (BoundingBox_5.Position - v3.Position).Magnitude
                    - BoundingBox_6.Z
            else
                Magnitude = ((Vector3.new((character:GetPrimaryPartCFrame()).p.x, v3.Position.Y, (character:GetPrimaryPartCFrame()).p.z)) - v3.Position).Magnitude
            end

            if Magnitude < v1 then
                if not (v8 > 3) then
                    v6 = v1 * 0.75
                    v5 = if not (Magnitude < v6) then
                        (1 - (Magnitude - v6) / (v1 - v6)) * u42
                    else
                        u42
                else
                    v5 = 1
                end
            end

            if not a1.subjects[v7].lastTransparency then
                v6 = a1.subjects[v7]
                v6.transparencyDirty = true
            end

            v5 = math.clamp(v5, 0, 1)

            if a1.subjects[v7].transparencyDirty then
                for k2, i in pairs(a1.subjects[v7].cachedParts) do
                    k2.LocalTransparencyModifier = v5
                end

                v6 = a1.subjects[v7]
                v6.transparencyDirty = false
                a1.subjects[v7].lastTransparency = v5
            elseif a1.subjects[v7].lastTransparency ~= v5 then
                for k3, j in pairs(a1.subjects[v7].cachedParts) do
                    k3.LocalTransparencyModifier = v5
                end

                v6 = a1.subjects[v7]
                v6.transparencyDirty = false
                a1.subjects[v7].lastTransparency = v5
            end

            Tool = character:FindFirstChildOfClass("Tool")

            if Tool then
                for k4, k5 in pairs(Tool:GetChildren()) do
                    if k5:IsA("BasePart") then
                        k5.LocalTransparencyModifier = v5
                    end
                end
            end

            v7 = v7 + 1
        end
    end
end

return u27