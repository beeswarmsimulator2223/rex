-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Utils.getGuiObjectIsObscured
-- Decompile time: 3.13 ms

local CoreGui = game:GetService("CoreGui")
local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local FIntAXGuiObjectIsObscuredPadding = require(BulkPurchaseApp.Flags.FIntAXGuiObjectIsObscuredPadding)
local FFlagFixBulkPurchaseTopBarObfuscation = require(Parent.SharedFlags).FFlagFixBulkPurchaseTopBarObfuscation

local function isTransparentImageLabel(a1)
    -- Line: 7
    -- upvalues: FFlagFixBulkPurchaseTopBarObfuscation (val)
    -- types: a1: userdata
    return FFlagFixBulkPurchaseTopBarObfuscation
        and a1:IsA("ImageLabel") and a1.ImageTransparency == 1
end

local function hasDefaultTransparency(a1)
    -- Line: 11
    -- upvalues: FFlagFixBulkPurchaseTopBarObfuscation (val)
    -- types: a1: userdata
    local v1 = FFlagFixBulkPurchaseTopBarObfuscation

    if v1 then
        v1 = false

        if a1.BackgroundTransparency == 0 then
            v1 = a1:HasTag("gui-object-defaults") and not a1:HasTag("x-default-transparency")
        end
    end

    return v1
end

local function getGuiObjectIsObscuredAtPosition(a1, a2, a3)
    -- Line: 18
    -- upvalues: CoreGui (val), FFlagFixBulkPurchaseTopBarObfuscation (val)
    -- types: a1: userdata, a2: number, a3: number
    local v1
    local v2 = CoreGui:GetGuiObjectsAtPosition(a2, a3)
    local v3 = nil
    local v4 = nil
    local v5 = a1

    for i, j in v2, v3, v4 do
        if not j:IsA("Frame")
            and (not FFlagFixBulkPurchaseTopBarObfuscation
                or not j:IsA("ImageLabel") or not (j.ImageTransparency == 1)) then
            if j:IsDescendantOf(v5) then
                continue
            end

            if j == v5 then
                return false
            end

            return true
        end

        if j.Active == false then
            if j.BackgroundTransparency ~= 1 then
                v1 = FFlagFixBulkPurchaseTopBarObfuscation

                if v1 then
                    v1 = false

                    if j.BackgroundTransparency == 0 then
                        v1 = j:HasTag("gui-object-defaults") and not j:HasTag("x-default-transparency")
                    end
                end

                if not v1 and not j:IsDescendantOf(v5) then
                    if j == v5 then
                        return false
                    end

                    return true
                end
            end

            continue
        end

        if not j:IsDescendantOf(v5) then
            if j == v5 then
                return false
            end

            return true
        end
    end

    return false
end

return function(a1)
    -- Line: 39
    -- upvalues: getGuiObjectIsObscuredAtPosition (val), FIntAXGuiObjectIsObscuredPadding (val)
    -- types: a1: userdata
    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = AbsolutePosition + AbsoluteSize * 0.5
    local v2 = AbsolutePosition + AbsoluteSize
    local v3 = AbsolutePosition + Vector2.new(AbsoluteSize.X, 0)
    local v4 = AbsolutePosition + Vector2.new(0, AbsoluteSize.Y)
    local v5 = AbsolutePosition
        + AbsoluteSize * Vector2.new(math.random(1, 9) / 10, math.random(1, 9) / 10)

    return getGuiObjectIsObscuredAtPosition(a1, v1.X, v1.Y)
        or getGuiObjectIsObscuredAtPosition(a1, AbsolutePosition.X + FIntAXGuiObjectIsObscuredPadding, AbsolutePosition.Y + FIntAXGuiObjectIsObscuredPadding)
            or getGuiObjectIsObscuredAtPosition(a1, v4.X + FIntAXGuiObjectIsObscuredPadding, v4.Y - FIntAXGuiObjectIsObscuredPadding)
                or getGuiObjectIsObscuredAtPosition(a1, v3.X - FIntAXGuiObjectIsObscuredPadding, v3.Y + FIntAXGuiObjectIsObscuredPadding)
                    or getGuiObjectIsObscuredAtPosition(a1, v2.X - FIntAXGuiObjectIsObscuredPadding, v2.Y - FIntAXGuiObjectIsObscuredPadding)
                        or getGuiObjectIsObscuredAtPosition(a1, math.floor(v5.X), (math.floor(v5.Y)))
end