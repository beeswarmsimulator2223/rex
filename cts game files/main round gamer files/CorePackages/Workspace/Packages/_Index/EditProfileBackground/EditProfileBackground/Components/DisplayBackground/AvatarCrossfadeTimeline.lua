-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Components.DisplayBackground.AvatarCrossfadeTimeline
-- Decompile time: 4.64 ms

local TweenService = game:GetService("TweenService")

local function ease(a1) -- Line: 19; upvalues: TweenService (val); types: a1: number
    return TweenService:GetValue(math.clamp(a1, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
end

local function getStandInTransparencyWhileLoading(a1, a2)
    -- Line: 23
    -- upvalues: TweenService (val)
    -- types: a1: number, a2: boolean
    local v1 = a1 - 0.15

    if v1 <= 0 then
        return 1
    end

    local v2 = 0.2

    if not a2 then
        v2 = v2 + (0.5 - math.cos(6.283185307179586 * v1 / 1.6) * 0.5) * 0.25
    end

    return (v2 - 1)
        * TweenService:GetValue(math.clamp(v1 / 0.25, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        + 1
end

return {
    sample = function(a1, a2, a3) -- Line: 38; upvalues: TweenService (val); types: a1: number, a2: number?, a3: boolean
        local v1, v2, v3

        if a2 == nil then
            v1 = {avatarTransparency = 1, isSettled = false}
            v3 = a1 - 0.15

            if not (v3 <= 0) then
                local v4 = 0.2

                if not a3 then
                    v4 = v4 + (0.5 - math.cos(6.283185307179586 * v3 / 1.6) * 0.5) * 0.25
                end

                v2 = (v4 - 1)
                    * TweenService:GetValue(math.clamp(v3 / 0.25, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                    + 1
            else
                v2 = 1
            end

            v1.standInTransparency = v2

            return v1
        end

        v2 = a2 - 0.15

        if not (v2 <= 0) then
            v3 = 0.2

            if not a3 then
                v3 = v3 + (0.5 - math.cos(6.283185307179586 * v2 / 1.6) * 0.5) * 0.25
            end

            v1 = (v3 - 1)
                * TweenService:GetValue(math.clamp(v2 / 0.25, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                + 1
        else
            v1 = 1
        end

        v2 = a1 - a2
        v3 = if not (v1 >= 1) then 0.1 else 0

        return {
            avatarTransparency = 1
                - TweenService:GetValue(math.clamp((v2 - v3) / 0.2, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            standInTransparency = v1
                + (1 - v1)
                    * TweenService:GetValue(math.clamp(v2 / 0.1, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            isSettled = v3 + 0.2 <= v2,
        }
    end,
    STAND_IN_DELAY_SECONDS = 0.15,
    STAND_IN_FADE_OUT_SECONDS = 0.1,
    AVATAR_FADE_IN_SECONDS = 0.2,
}