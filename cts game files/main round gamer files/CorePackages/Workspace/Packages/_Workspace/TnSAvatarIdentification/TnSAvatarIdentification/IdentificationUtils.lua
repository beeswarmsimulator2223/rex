-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TnSAvatarIdentification.TnSAvatarIdentification.IdentificationUtils
-- Decompile time: 9.82 ms

local TnSAvatarIdentification = script:FindFirstAncestor("TnSAvatarIdentification")
local GetFFlagReportAnythingFixConvexHullCalculation = require(TnSAvatarIdentification.Flags.GetFFlagReportAnythingFixConvexHullCalculation)
local CoreGui = game:GetService("CoreGui")
local u18 = Vector2.new(0, 0)
local u22 = Vector2.new((1 / 0), (1 / 0))

local function v1(a1) -- Line: 52; types: a1: userdata
    local v1 = true

    if not (a1.Y < 0) then
        v1 = true

        if not (1 < a1.Y) then
            v1 = true

            if not (a1.X < 0) then
                v1 = 1 < a1.X
            end
        end
    end

    return v1
end

function worldToFullViewportPointNormalized(a1, a2, a3) -- Line: 56; types: a1: vector, a2: userdata, a3: table
    local v1 = a2:WorldToViewportPoint(a1)
    local v2 = Vector2.new((v1.X + a3.insets.left) / a3.width, (v1.Y + a3.insets.top) / a3.height)
    local Z = v1.Z
    local v3 = true

    if not (v2.Y < 0) then
        v3 = true

        if not (1 < v2.Y) then
            v3 = true

            if not (v2.X < 0) then
                v3 = 1 < v2.X
            end
        end
    end

    return v2, Z, not v3 and 0 < v1.Z
end

function getViewportCorners(a1, a2, a3)
    -- Line: 73
    -- upvalues: u22 (val), u18 (val), GetFFlagReportAnythingFixConvexHullCalculation (val)
    -- types: a1: table, a2: userdata, a3: table?
    local v1, v2, v3, v4, v5
    local v6 = u22
    local v7 = u18
    local v8 = 0
    local v9, v10 = a3, a2

    for i, v in ipairs(a1) do
        assert(v9, "getViewportCorners requires viewportInfo")

        v3, v4, v5 = worldToFullViewportPointNormalized(v, v10, v9)
        v1 = v3
        v2 = v5

        if not v2 then
            v1 = Vector2.new(math.clamp(v1.X, 0, 1), (math.clamp(v1.Y, 0, 1)))
        end

        if not GetFFlagReportAnythingFixConvexHullCalculation() or v2 then
            v8 = v8 + 1
        end

        v6 = v6:Min(v1)
        v7 = v7:Max(v1)
    end

    if v8 <= 2 then
        return u22, u18
    end

    return v6, v7
end

function shouldIgnoreLocalCharacter(a1) -- Line: 109; types: a1: userdata
    local Head = a1:FindFirstChild("Head")

    if Head and Head:IsA("BasePart") then
        return 0.95 <= Head.LocalTransparencyModifier
    end

    return false
end

function getLocalCharacterPosition(a1) -- Line: 118; types: a1: userdata
    local HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return nil
    end

    return HumanoidRootPart.Position
end

return {
    getViewportInfo = function() -- Line: 17; upvalues: CoreGui (val)
        assert(CoreGui, "getViewportInfo requires CoreGui to be available")

        local _FullscreenTestGui_AvatarID = CoreGui:FindFirstChild("_FullscreenTestGui_AvatarID")

        if not _FullscreenTestGui_AvatarID then
            _FullscreenTestGui_AvatarID = Instance.new("ScreenGui")
            _FullscreenTestGui_AvatarID.Name = "_FullscreenTestGui_AvatarID"
            _FullscreenTestGui_AvatarID.Parent = CoreGui
            _FullscreenTestGui_AvatarID.ScreenInsets = Enum.ScreenInsets.None
        end

        local _DeviceTestGui_AvatarID = CoreGui:FindFirstChild("_DeviceTestGui_AvatarID")

        if not _DeviceTestGui_AvatarID then
            _DeviceTestGui_AvatarID = Instance.new("ScreenGui")
            _DeviceTestGui_AvatarID.Name = "_DeviceTestGui_AvatarID"
            _DeviceTestGui_AvatarID.Parent = CoreGui
            _DeviceTestGui_AvatarID.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
        end

        local v1 = _DeviceTestGui_AvatarID.AbsolutePosition
            - _FullscreenTestGui_AvatarID.AbsolutePosition
        local v2 = _FullscreenTestGui_AvatarID.AbsolutePosition
            + _FullscreenTestGui_AvatarID.AbsoluteSize
            - (_DeviceTestGui_AvatarID.AbsolutePosition + _DeviceTestGui_AvatarID.AbsoluteSize)

        return {
            width = _FullscreenTestGui_AvatarID.AbsoluteSize.X,
            height = _FullscreenTestGui_AvatarID.AbsoluteSize.Y,
            insets = {left = v1.X, top = v1.Y, right = v2.X, bottom = v2.Y},
        }
    end,
    getViewportCorners = getViewportCorners,
    worldToFullViewportPointNormalized = worldToFullViewportPointNormalized,
    shouldIgnoreLocalCharacter = shouldIgnoreLocalCharacter,
    getLocalCharacterPosition = getLocalCharacterPosition,
    defaultMin = u22,
}