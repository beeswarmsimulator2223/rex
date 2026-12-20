-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrSpatialUi.VrSpatialUi.registerRoactPanel
-- Decompile time: 10.62 ms

local VrSpatialUi = script:FindFirstAncestor("VrSpatialUi")
local HttpService = game:GetService("HttpService")
local UIManager = require(VrSpatialUi.UIManager)
local Constants = require(VrSpatialUi.Constants)
local FFlagEnableSpatialUIBottomBarFixPlaceFilter = require(VrSpatialUi.Flags.FFlagEnableSpatialUIBottomBarFixPlaceFilter)

local function createInertDecoy(a1, a2) -- Line: 17; types: a1: string, a2: userdata?
    local Part = Instance.new("Part")
    Part.Name = a1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanTouch = false
    Part.CanQuery = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)

    Part:SetAttribute("_isProtectedSpatialUIPart", true)

    Part.Parent = a2
end

local function renameAndProtectPart(a1) -- Line: 37; upvalues: HttpService (val); types: a1: userdata
    if a1:GetAttribute("_isProtectedSpatialUIPart") then
        return
    end

    local Name = a1.Name
    local Parent = a1.Parent

    a1:SetAttribute("_isProtectedSpatialUIPart", true)

    a1.Name = HttpService:GenerateGUID(false)
    local Part = Instance.new("Part")
    Part.Name = Name
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanTouch = false
    Part.CanQuery = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)

    Part:SetAttribute("_isProtectedSpatialUIPart", true)

    Part.Parent = Parent
end

local function setupBottomBarRuntime(a1) -- Line: 48; upvalues: HttpService (val); types: a1: userdata?
    if a1 == nil then
        return
    end

    local Adornee = a1.Adornee

    if Adornee == nil or Adornee:GetAttribute("_isProtectedSpatialUIPart") then
        return
    end

    local Name = Adornee.Name
    local Parent = Adornee.Parent

    Adornee:SetAttribute("_isProtectedSpatialUIPart", true)

    Adornee.Name = HttpService:GenerateGUID(false)
    local Part = Instance.new("Part")
    Part.Name = Name
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanTouch = false
    Part.CanQuery = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)

    Part:SetAttribute("_isProtectedSpatialUIPart", true)

    Part.Parent = Parent
end

return function(a1, a2, a3, a4)
    -- Line: 61
    -- upvalues: Constants (val), FFlagEnableSpatialUIBottomBarFixPlaceFilter (val), HttpService (val), UIManager (val)
    -- types: a1: table, a4: boolean?
    local v1 = nil
    local v2 = Constants.ROACT_PANEL_UIGROUP_MAP[a2]

    if v2 then
        v1 = {uiGroupElementOffset = Constants.ROACT_PANEL_UIGROUP_ELEMENT_OFFSET_MAP[a2]}
    end

    local v3 = {
        headScale = 1,
        keepVisibleWhenTopBarHidden = a4,
        panelObject = a1.current,
        uiType = Constants.SpatialUIType.SpatialUIRoact,
        panelType = a2,
        panelPositionProps = {uiGroup = v2, cameraFixedPanelProp = v1},
    }

    if FFlagEnableSpatialUIBottomBarFixPlaceFilter and a2 == Constants.PanelType.BottomBar then
        local current = a1.current

        if current ~= nil then
            local Adornee = current.Adornee

            if Adornee ~= nil and not Adornee:GetAttribute("_isProtectedSpatialUIPart") then
                local Name = Adornee.Name
                local Parent = Adornee.Parent

                Adornee:SetAttribute("_isProtectedSpatialUIPart", true)

                Adornee.Name = HttpService:GenerateGUID(false)
                local Part = Instance.new("Part")
                Part.Name = Name
                Part.Anchored = true
                Part.CanCollide = false
                Part.CanTouch = false
                Part.CanQuery = false
                Part.CastShadow = false
                Part.Transparency = 1
                Part.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)

                Part:SetAttribute("_isProtectedSpatialUIPart", true)

                Part.Parent = Parent
            end
        end
    end

    UIManager.getInstance():registerRoactPanel(a2, v3, a3)
end