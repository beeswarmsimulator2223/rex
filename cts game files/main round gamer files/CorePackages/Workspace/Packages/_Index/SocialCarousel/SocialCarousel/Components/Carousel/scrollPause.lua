-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.Carousel.scrollPause
-- Decompile time: 1.37 ms

return {
    SETTLE_SECONDS = 0.15,
    initialState = function() -- Line: 14
        return {idleSeconds = 0, interacting = false}
    end,
    advance = function(a1, a2, a3, a4, a5) -- Line: 38; types: a1: table, a2: number, a3: number, a4: boolean?, a5: number?
        local canvasY = if a5 == nil then a1.canvasY else a5

        if a1.canvasX == nil then
            return {idleSeconds = 0.15, interacting = false, canvasX = a2, canvasY = canvasY}
        end

        local v1 = false

        if a5 ~= nil then
            v1 = a5 ~= a1.canvasY
        end

        if a2 == a1.canvasX and not v1 then
            if a4 == true then
                return {
                    interacting = true,
                    canvasX = a2,
                    canvasY = canvasY,
                    idleSeconds = a1.idleSeconds + math.max(a3, 0),
                }
            end

            if not a1.interacting then
                return a1
            end

            local v2 = a1.idleSeconds + math.max(a3, 0)

            return {canvasX = a2, canvasY = canvasY, idleSeconds = v2, interacting = v2 < 0.15}
        end

        return {idleSeconds = 0, interacting = true, canvasX = a2, canvasY = canvasY}
    end,
    isPointerHold = function(a1) -- Line: 23
        local v1 = true

        if a1 ~= Enum.UserInputType.MouseButton1 then
            v1 = a1 == Enum.UserInputType.Touch
        end

        return v1
    end,
    pointerIsInside = function(a1, a2, a3) -- Line: 28; types: a1: userdata, a2: userdata, a3: userdata
        if not (a2.X <= 0) and not (a2.Y <= 0) then
            local v1 = false

            if a1.X <= a3.X then
                v1 = false

                if a1.Y <= a3.Y then
                    v1 = false

                    if a3.X <= a1.X + a2.X then
                        v1 = a3.Y <= a1.Y + a2.Y
                    end
                end
            end

            return v1
        end

        return false
    end,
}