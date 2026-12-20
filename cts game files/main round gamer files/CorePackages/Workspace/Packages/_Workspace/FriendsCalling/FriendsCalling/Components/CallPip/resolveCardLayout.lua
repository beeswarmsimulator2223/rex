-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.CallPip.resolveCardLayout
-- Decompile time: 5.03 ms

local Parent = (script:FindFirstAncestor("FriendsCalling")).Parent
local Edge = require(Parent.FloatingWindow).Edge
local u10 = {minimumHiddenFraction = 0.25, visiblePixels = 28}
u10.edges = {Edge.Left, Edge.Right}
local u14 = {minimumHiddenFraction = 0.25, visiblePixels = 28}
u14.edges = {Edge.Left}
local u17 = {minimumHiddenFraction = 0.25, visiblePixels = 28}
u17.edges = {Edge.Right}

local function screenEdgeInsets(a1, a2) -- Line: 63; types: a2: number
    return {
        bottom = math.max(a1.bottom, a2),
        left = math.max(a1.left, a2),
        right = math.max(a1.right, a2),
        top = math.max(a1.top, a2),
    }
end

local function collapsedStashOptions(a1, a2)
    -- Line: 75
    -- upvalues: u10 (val), u17 (val), u14 (val)
    -- types: a2: number
    local v1 = false

    if a2 < a1.left then
        v1 = a1.right < a1.left
    end

    local v2 = false

    if a2 < a1.right then
        v2 = a1.left < a1.right
    end

    if not v1 and not v2 then
        return u10
    end

    if v1 then
        return u17
    end

    return u14
end

local function resolveExpandedCard(a1) -- Line: 90; types: a1: table
    if a1.isPortrait then
        local top = a1.deviceBounds.top
        local topStaysOpen = a1.topStaysOpen

        return {
            boundsInsets = {bottom = 0, left = 0, right = 0, top = if not topStaysOpen then 0 else top},
            hasRoundedCorners = topStaysOpen,
            size = UDim2.fromScale(1, 1),
            topPadding = if not topStaysOpen then top else 0,
        }
    end

    local v1 = {hasRoundedCorners = true, topPadding = 0}
    local deviceBounds = a1.deviceBounds
    local edgeMargin = a1.edgeMargin
    v1.boundsInsets = {
        bottom = math.max(deviceBounds.bottom, edgeMargin),
        left = math.max(deviceBounds.left, edgeMargin),
        right = math.max(deviceBounds.right, edgeMargin),
        top = math.max(deviceBounds.top, edgeMargin),
    }
    v1.size = UDim2.new(0, 416, 1, 0)

    return v1
end

return function(a1)
    -- Line: 110
    -- upvalues: u10 (val), u17 (val), u14 (val), resolveExpandedCard (val)
    -- types: a1: table
    local v1 = {}
    local v2 = {}
    local deviceBounds = a1.deviceBounds
    local edgeMargin = a1.edgeMargin
    v2.boundsInsets = {
        bottom = math.max(deviceBounds.bottom, edgeMargin),
        left = math.max(deviceBounds.left, edgeMargin),
        right = math.max(deviceBounds.right, edgeMargin),
        top = math.max(deviceBounds.top, edgeMargin),
    }
    local deviceBounds_2 = a1.deviceBounds
    local edgeMargin_2 = a1.edgeMargin
    local v3 = false

    if edgeMargin_2 < deviceBounds_2.left then
        v3 = deviceBounds_2.right < deviceBounds_2.left
    end

    local v4 = false

    if edgeMargin_2 < deviceBounds_2.right then
        v4 = deviceBounds_2.left < deviceBounds_2.right
    end

    v2.stashOptions = if v3 then
        if not v3 then u14 else u17
    else
        if v4 then if not v3 then u14 else u17 else u10
    v1.collapsed = v2
    v1.expanded = resolveExpandedCard(a1)

    return v1
end