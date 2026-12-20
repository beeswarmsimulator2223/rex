-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.AnimationAutoplay.measureAnimationTiles
-- Decompile time: 6.95 ms

local Workspace = game:GetService("Workspace")
local AnimationAutoplayTuning = require(script.Parent.AnimationAutoplayTuning)

require(script.Parent.Types)

local carouselMinVisibleFraction = AnimationAutoplayTuning.carouselMinVisibleFraction

local function getVisibleSize(a1, a2) -- Line: 22; types: a1: table, a2: table
    local left = a1.left
    local top = a1.top
    local right = a1.right
    local bottom = a1.bottom

    for i, j in a2 do
        left = math.max(left, j.left)
        top = math.max(top, j.top)
        right = math.min(right, j.right)
        bottom = math.min(bottom, j.bottom)
    end

    return right - left, bottom - top
end

local function boundsOf(a1, a2) -- Line: 33; types: a1: userdata, a2: userdata
    return {
        left = a1.X,
        top = a1.Y,
        right = a1.X + a2.X,
        bottom = a1.Y + a2.Y,
    }
end

local function inspect(a1) -- Line: 39; types: a1: userdata
    local AbsoluteCanvasSize, AbsolutePosition, AbsolutePosition_2, AbsoluteSize, AbsoluteWindowSize,
        AbsoluteWindowSize_2, ScrollingDirection, X, Y, v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local Parent = a1

    while Parent do
        if not Parent:IsA("GuiObject") then
            if Parent:IsA("LayerCollector") and not Parent.Enabled then
                return false, v3, nil, nil
            end
        else
            v1 = Parent

            if not v1.Visible then
                return false, v3, nil, nil
            end

            if Parent ~= a1 then
                if Parent:IsA("ScrollingFrame") then
                    v2 = Parent
                    AbsolutePosition = v2.AbsolutePosition
                    AbsoluteWindowSize = v2.AbsoluteWindowSize

                    table.insert(
                        v3,
                        {
                            left = AbsolutePosition.X,
                            top = AbsolutePosition.Y,
                            right = AbsolutePosition.X + AbsoluteWindowSize.X,
                            bottom = AbsolutePosition.Y + AbsoluteWindowSize.Y,
                        }
                    )

                    ScrollingDirection = v2.ScrollingDirection
                    AbsoluteCanvasSize = v2.AbsoluteCanvasSize
                    AbsoluteWindowSize_2 = v2.AbsoluteWindowSize

                    if v4 == nil and ScrollingDirection ~= Enum.ScrollingDirection.X then
                        Y = AbsoluteCanvasSize.Y

                        if AbsoluteWindowSize_2.Y + 1 < Y then
                            v4 = v2
                        end
                    end

                    if v5 == nil and ScrollingDirection ~= Enum.ScrollingDirection.Y then
                        X = AbsoluteCanvasSize.X

                        if AbsoluteWindowSize_2.X + 1 < X then
                            v5 = v2
                        end
                    end
                elseif v1.ClipsDescendants then
                    AbsolutePosition_2 = v1.AbsolutePosition
                    AbsoluteSize = v1.AbsoluteSize

                    table.insert(
                        v3,
                        {
                            left = AbsolutePosition_2.X,
                            top = AbsolutePosition_2.Y,
                            right = AbsolutePosition_2.X + AbsoluteSize.X,
                            bottom = AbsolutePosition_2.Y + AbsoluteSize.Y,
                        }
                    )
                end
            end
        end

        Parent = Parent.Parent
    end

    return true, v3, v4, v5
end

return {
    measureAnimationTiles = function(a1)
        -- Line: 80
        -- upvalues: Workspace (val), getVisibleSize (val), carouselMinVisibleFraction (val), inspect (val)
        -- types: a1: table
        local AbsolutePosition, AbsoluteSize, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
        local CurrentCamera = Workspace.CurrentCamera
        local ViewportSize = if not CurrentCamera then
            Vector2.new(1920, 1080)
        else
            CurrentCamera.ViewportSize
        local v12 = {left = 0, top = 0, right = ViewportSize.X, bottom = ViewportSize.Y}
        local u131 = {}
        local u98 = 0

        local function idOf(a1) -- Line: 86; upvalues: u131 (val), u98 (ref); types: a1: userdata
            local v1 = u131[a1]

            if v1 == nil then
                u98 = u98 + 1
                u131[a1] = u98
            end

            return v1
        end

        local v13 = {}
        local v14 = nil
        local v15 = nil

        for i, j in a1, v14, v15 do
            AbsoluteSize = j.AbsoluteSize

            if j.Parent ~= nil and not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
                AbsolutePosition = j.AbsolutePosition
                v2 = {
                    left = AbsolutePosition.X,
                    top = AbsolutePosition.Y,
                    right = AbsolutePosition.X + AbsoluteSize.X,
                    bottom = AbsolutePosition.Y + AbsoluteSize.Y,
                }
                v3 = {v12}
                v1, v2 = getVisibleSize(v2, v3)

                if not (v2 <= 0) and not (v1 < AbsoluteSize.X * carouselMinVisibleFraction) then
                    v3, v4, v5, v6 = inspect(j)

                    if v3 then
                        table.insert(v4, v12)

                        v7, v8 = getVisibleSize(
                            {
                                left = AbsolutePosition.X,
                                top = AbsolutePosition.Y,
                                right = AbsolutePosition.X + AbsoluteSize.X,
                                bottom = AbsolutePosition.Y + AbsoluteSize.Y,
                            },
                            v4
                        )

                        if not (v8 <= 0) and not (v7 < AbsoluteSize.X * carouselMinVisibleFraction) then
                            v9 = {
                                key = i,
                                x = AbsolutePosition.X,
                                y = AbsolutePosition.Y,
                                height = AbsoluteSize.Y,
                                visibleHeight = v8,
                            }

                            if not v6 then
                                if not v5 then
                                    v11 = 0
                                else
                                    v11 = u131[v5]

                                    if v11 == nil then
                                        u98 = u98 + 1
                                        u131[v5] = u98
                                    end
                                end

                                v10 = ("grid:%*"):format(v11)
                            else
                                v11 = u131[v6]

                                if v11 == nil then
                                    u98 = u98 + 1
                                    u131[v6] = u98
                                end

                                v10 = ("carousel:%*"):format(v11)
                            end

                            v9.groupId = v10
                            v9.isCarousel = v6 ~= nil

                            table.insert(v13, v9)
                        end
                    end
                end
            end
        end

        return v13
    end,
    isTileShown = function(a1) -- Line: 73; upvalues: inspect (val); types: a1: userdata
        if a1.Parent == nil then
            return false
        end

        return (inspect(a1))
    end,
    getVisibleSize = getVisibleSize,
}