-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.UnifiedEventLoggingUtils
-- Decompile time: 4.39 ms

local getParentScrollingFrames
local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local CoreGui = game:GetService("CoreGui")
local Dash = require(Parent.Dash)
local UnifiedEventLogConstants = require(script.Parent.Parent.UnifiedEventLogConstants)
local FFlagAXMISEnableMultiShoppingUnifiedEvents = (require(Parent.AvatarExperienceFlags)).FFlagAXMISEnableMultiShoppingUnifiedEvents
local u24 = {}

function getParentScrollingFrames(a1, a2)
    -- Line: 13
    -- upvalues: getParentScrollingFrames (val)
    -- types: a1: userdata, a2: table?
    if not a2 then
        a2 = {}
    end

    local v1 = a1:FindFirstAncestorWhichIsA("ScrollingFrame")

    if not v1 then
        return a2
    end

    table.insert(a2, v1)

    return getParentScrollingFrames(v1, a2)
end

function u24.getUnifiedLoggingFieldName(a1) -- Line: 27; upvalues: UnifiedEventLogConstants (val); types: a1: string
    return a1.sub(a1, string.len(UnifiedEventLogConstants.ATTRIBUTE_PREFIX) + 1, (string.len(a1)))
end

function u24.isUnifiedLoggingAttribute(a1)
    -- Line: 32
    -- upvalues: Dash (val), UnifiedEventLogConstants (val)
    -- types: a1: string
    return Dash.startsWith(a1, UnifiedEventLogConstants.ATTRIBUTE_PREFIX)
end

function u24.formatLookTypeAttribute(a1) -- Line: 36; types: a1: string
    return string.upper("LOOK_TYPE_" .. a1)
end

if FFlagAXMISEnableMultiShoppingUnifiedEvents then
    function u24.getFieldsToSendFromInstanceAttributes(a1) -- Line: 41; upvalues: u24 (val)
        local v1 = {}

        if a1 then
            for i, j in a1 do
                if u24.isUnifiedLoggingAttribute(i) then
                    v1[u24.getUnifiedLoggingFieldName(i)] = j
                end
            end
        end

        return v1
    end
end

function u24.getElementSizeAndPosition(a1)
    -- Line: 56
    -- upvalues: getParentScrollingFrames (val)
    -- types: a1: userdata
    local v1
    local X = a1.AbsolutePosition.X
    local Y = a1.AbsolutePosition.Y
    local v2 = {}
    local v3 = a1:FindFirstAncestorWhichIsA("ScrollingFrame")

    if v3 then
        table.insert(v2, v3)

        v1 = getParentScrollingFrames(v3, v2)
    else
        v1 = v2
    end

    if v1 then
        for i, j in v1 do
            X = X + j.CanvasPosition.X
            Y = Y + j.CanvasPosition.Y
        end
    end

    return {
        elementSizeWidth = math.round(a1.AbsoluteSize.X),
        elementSizeHeight = math.round(a1.AbsoluteSize.Y),
        elementCoordinatesX = math.round(a1.AbsolutePosition.X),
        elementCoordinatesY = math.round(a1.AbsolutePosition.Y),
        elementRelativePositionX = math.round(X),
        elementRelativePositionY = math.round(Y),
    }
end

function u24.getScreenSize(a1) -- Line: 77; upvalues: CoreGui (val); types: a1: userdata
    local v1 = nil
    local v2 = a1:FindFirstAncestorOfClass("ScreenGui")

    if not v2 or not v2:IsA("ScreenGui") then
        local LuaAppScreenGui = CoreGui:FindFirstChild("LuaAppScreenGui")
        local MainAppScreen_SurfaceGui = if not LuaAppScreenGui then
            nil
        else
            LuaAppScreenGui:FindFirstChild("MainAppScreen_SurfaceGui")

        if MainAppScreen_SurfaceGui and MainAppScreen_SurfaceGui:IsA("SurfaceGui") then
            v1 = MainAppScreen_SurfaceGui
        end
    else
        v1 = v2
    end

    local v3 = {
        screenSizeWidth = if not v1 or not v1.AbsoluteSize then
            nil
        else
            math.round(v1.AbsoluteSize.X),
    }
    v3.screenSizeHeight = if not v1 or not v1.AbsoluteSize then
        nil
    else
        math.round(v1.AbsoluteSize.Y)

    return v3
end

return u24