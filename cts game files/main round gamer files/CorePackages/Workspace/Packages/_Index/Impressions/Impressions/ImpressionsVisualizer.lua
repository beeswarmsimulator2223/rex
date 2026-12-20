-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Impressions.Impressions.ImpressionsVisualizer
-- Decompile time: 9.46 ms

local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local Parent = (script:FindFirstAncestor("Impressions")).Parent
local Cryo = require(Parent.Cryo)
local Constants = require(script.Parent.Constants)
local u29 = game:DefineFastFlag("DebugEnableImpressionsVisualizer", false)
local u30 = {}
local v1 = Color3.new(0.941176, 0.941176, 0.015686)
local v2 = Color3.new(0.890196, 0.058823, 0.058823)
local v3 = Color3.new(0.031372, 0.870588, 0.031372)
local v4 = Color3.new(0.866666, 0.039215, 0.647058)
local v5 = Color3.new(0.035294, 0.631372, 0.866666)
local v6 = Color3.new(0.882352, 0.556862, 0.035294)
u30[1] = v1
u30[2] = v2
u30[3] = v3
u30[4] = v4
u30[5] = v5
u30[6] = v6
u30[7] = Color3.new(0.729411, 0.043137, 0.835294)
local u66 = 1
local u68 = {BackgroundTransparency = 0, BorderSizePixel = 15, ZIndex = 100}
u68.BackgroundColor3 = Color3.new(1, 1, 1)
u68.BorderColor3 = Color3.new(1, 1, 1)
u68.BorderMode = Enum.BorderMode.Outline
local u80 = {BackgroundTransparency = 0.65, BorderSizePixel = 8}
local u81 = {}
u81.__index = u81

local function getTaggedInstances(a1) -- Line: 82; upvalues: CollectionService (val), Constants (val)
    local Attribute, ItemIndex
    local v1 = {}

    for i, v in ipairs((CollectionService:GetTagged(a1))) do
        ItemIndex = Constants.ItemIndex
        Attribute = v:GetAttribute(ItemIndex)

        if Attribute and v:IsA("GuiObject") then
            v1[Attribute] = v
        end
    end

    return v1
end

function u81.new(a1, a2) -- Line: 95; upvalues: u30 (val), u66 (ref), u81 (val), u29 (val), RunService (val)
    local u2 = {impressionsTag = a1}
    u2.highlightedInstances = {}
    u2.originalInstances = {}
    u2.highlightColor = u30[u66]
    local v1 = a2
        or function(a1) -- Line: 101
            return a1
        end
    u2.customKeyMapper = v1

    setmetatable(u2, u81)

    if u29 then
        u66 = u66 + 1
        v1 = u66

        if #u30 < v1 then
            u66 = u66 % #u30
        end

        if a1 then
            local u28 = nil
            u28 = RunService.RenderStepped:Connect(function(a1) -- Line: 115; upvalues: u2 (val), u28 (ref)
                if u2 then
                    u2:_step(a1)
                    return
                end

                if u28 then
                    u28:Disconnect()
                end
            end)
            u2.renderConnection = u28
        end
    end

    return u2
end

function u81.destroy(a1) -- Line: 131
    if a1.renderConnection then
        a1.renderConnection:Disconnect()
    end
end

function u81:_startHighlightState(a2, a3, a4, a5, a6) -- Line: 137
    local v1 = self.highlightedInstances[a2]

    if v1 ~= nil then
        v1.highlightState = a3
    else
        self.highlightedInstances[a2] = {highlightState = a3, currentFields = {}}
        v1 = self.highlightedInstances[a2]
    end

    v1.totalDuration = a4
    v1.duration = a4
    v1.doLerp = a6

    if not a6 then
        v1.startFields = nil
        v1.targetFields = nil

        for k, v in pairs(a5) do
            v1.currentFields[k] = v
        end
    else
        local v2 = {}
        local v3 = {}

        for k2, i in pairs(a5) do
            v2[k2] = v1.currentFields[k2]
            v3[k2] = i
        end

        v1.startFields = v2
        v1.targetFields = v3
    end

    self.highlightedInstances[a2] = v1
end

function u81:_step(a2) -- Line: 172; upvalues: u80 (val), getTaggedInstances (val), u68 (val)
    local v1, v2, v3, v4, v5
    assert(self.impressionsTag, "impressionsTag is nil")

    local v6, v7 = self, a2

    for k, v in pairs(self.highlightedInstances) do
        if v.doLerp and v.duration ~= nil and v.totalDuration ~= nil then
            assert(v.startFields, "startFields is nil")
            assert(v.targetFields, "targetFields is nil")

            if not (v.duration <= 0) then
                v3 = math.clamp((v.totalDuration - v.duration) / v.totalDuration, 0, 1)

                for k2, i in pairs(v.targetFields) do
                    v1 = v.startFields[k2]
                    v2 = v1 + (i - v1) * v3
                    v.currentFields[k2] = v2
                end
            else
                v.doLerp = nil
                v.duration = nil

                for k3, j in pairs(v.targetFields) do
                    v.currentFields[k3] = j
                end
            end
        end

        if v.highlightState == "Highlight" then
            assert(v.duration ~= nil, "duration is nil")

            if v.duration <= 0 then
                v6:_startHighlightState(k, "FadeOut", 2.5, u80, true)
            end
        end

        if v.duration then
            v.duration = v.duration - v7
        end
    end

    for k4, k5 in pairs((getTaggedInstances(v6.impressionsTag))) do
        if k5 ~= nil then
            if v6.originalInstances[k5] == nil then
                v6.originalInstances[k5] = {}

                for k6, n in pairs(u68) do
                    v1 = v6.originalInstances[k5]
                    v1[k6] = k5[k6]
                end
            end

            v4 = v6.customKeyMapper(k4)
            v5 = v6.highlightedInstances[v4]

            if v5 == nil then
                v5 = {highlightState = "None", currentFields = {}}
                assert(v6.originalInstances[k5], "self.originalInstances[instance] is nil")

                for k7, m in pairs(v6.originalInstances[k5]) do
                    v5.currentFields[k7] = m
                end

                v6.highlightedInstances[v4] = v5
            end

            assert(v5 ~= nil, "stateData is nil")

            if v5.currentFields then
                for k8, i5 in pairs(v5.currentFields) do
                    k5[k8] = i5
                end
            end
        end
    end
end

function u81:_highlightImpression(a2) -- Line: 260; upvalues: Cryo (val), u68 (val)
    if self.highlightedInstances[a2] ~= nil
        and self.highlightedInstances[a2].highlightState ~= "None" then
        return
    end

    self:_startHighlightState(
        a2,
        "Highlight",
        1,
        Cryo.Dictionary.join(
            u68,
            {BackgroundColor3 = self.highlightColor, BorderColor3 = self.highlightColor}
        ),
        false
    )
end

function u81:_clearImpression(a2) -- Line: 275
    self.highlightedInstances[a2] = nil
end

function u81.onSendImpressions(a1, a2) -- Line: 279; upvalues: u29 (val)
    if not u29 then
        return
    end

    if a1.impressionsTag and a2 ~= nil and not (#a2 <= 0) then
        for i, v in ipairs(a2) do
            a1:_highlightImpression((a1.customKeyMapper(v)))
        end
    end
end

function u81.onClearImpressions(a1, a2) -- Line: 294; upvalues: u29 (val)
    if not u29 then
        return
    end

    if a1.impressionsTag and a2 ~= nil and not (#a2 <= 0) then
        for i, v in ipairs(a2) do
            a1:_clearImpression((a1.customKeyMapper(v)))
        end
    end
end

function u81.onClearAllImpressions(a1) -- Line: 309; upvalues: u29 (val)
    if not u29 or not a1.impressionsTag then
        return
    end

    local v1 = a1

    for k, v in pairs(a1.originalInstances) do
        for k2, i in pairs(v) do
            k[k2] = i
        end
    end

    v1.highlightedInstances = {}
    v1.originalInstances = {}
end

function u81.setCustomKeyMapper(a1, a2) -- Line: 329
    a1.customKeyMapper = a2
        or function(a1) -- Line: 330
            return a1
        end
end

function u81.setImpressionsTag(a1, a2) -- Line: 335
    a1.impressionsTag = a2
end

return u81