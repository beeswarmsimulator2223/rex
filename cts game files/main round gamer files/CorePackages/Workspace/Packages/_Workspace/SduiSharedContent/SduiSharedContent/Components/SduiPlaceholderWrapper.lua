-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiPlaceholderWrapper
-- Decompile time: 5.63 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Sine = Enum.EasingStyle.Sine
local u13 = {
    isPlaceholder = true,
    real = true,
    placeholder = true,
    transitionDurationSeconds = true,
    mountRealDuringPlaceholder = true,
    layoutOrder = true,
    zIndex = true,
    componentConfig = true,
    sduiContext = true,
    debugName = true,
    analyticsContext = true,
}

local function PlaceholderHost(a1)
    -- Line: 36
    -- upvalues: React (val), ReactOtter (val), Sine (val)
    -- types: a1: table
    local fadeOut = a1.fadeOut
    local durationSeconds = a1.durationSeconds
    local onFadeComplete = a1.onFadeComplete
    local v1 = {onFadeComplete}
    local v2 = React.useCallback(
        function(a1) -- Line: 43; upvalues: onFadeComplete (val); types: a1: number
            if a1 >= 1 then
                onFadeComplete()
            end
        end,
        v1
    )
    v1 = if not fadeOut then 0 else 1
    local v3, u19 = ReactOtter.useAnimatedBinding(v1, v2)
    local u24 = React.useRef(fadeOut)
    local v4 = {fadeOut, durationSeconds, u19}

    React.useEffect(
        function()
            -- Line: 53
            -- upvalues: u24 (val), fadeOut (val), u19 (val), ReactOtter (upval), durationSeconds (val), Sine (upval)
            local current = u24.current
            u24.current = fadeOut

            if current == fadeOut then
                return
            end

            u19(
                (ReactOtter.ease(
                    if not fadeOut then 0 else 1,
                    {duration = durationSeconds, easingStyle = Sine}
                ))
            )
        end,
        v4
    )

    return React.cloneElement(
        a1.placeholder,
        {transparencyBinding = v3, zIndex = a1.zIndex}
    )
end

return React.memo(function(a1)
    -- Line: 83
    -- upvalues: React (val), u13 (val), PlaceholderHost (val)
    -- types: a1: table
    local v1
    local u83 = a1.isPlaceholder == true
    local v2 = a1.transitionDurationSeconds or 0.15
    local u72, u12 = React.useState(u83)
    local v3 = {u83, u72}

    React.useEffect(
        function() -- Line: 89; upvalues: u83 (val), u72 (val), u12 (val)
            if u83 and not u72 then
                u12(true)
            end
        end,
        v3
    )

    local v4 = React.useCallback(
        function() -- Line: 95; upvalues: u12 (val)
            u12(false)
        end,
        {}
    )
    local v5 = a1.mountRealDuringPlaceholder == true
    local real = nil

    if u72 and u83 and not v5 or not a1.real then
        v1 = a1
    else
        local v6 = nil
        local v7 = nil
        local v8 = nil
        v1 = a1

        for i, j in a1, v7, v8 do
            if not u13[i] then
                if v6 == nil then
                    v6 = {}
                end

                v6[i] = j
            end
        end

        real = if not v6 then v1.real else React.cloneElement(v1.real, v6)
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = v1.layoutOrder,
            Size = UDim2.fromScale(1, 0),
            ZIndex = v1.zIndex,
        },
        {
            Real = real,
            Placeholder = if not u72 or not v1.placeholder then
                nil
            else
                React.createElement(
                    PlaceholderHost,
                    {
                        zIndex = (1 / 0),
                        placeholder = v1.placeholder,
                        fadeOut = not u83,
                        durationSeconds = v2,
                        onFadeComplete = v4,
                    }
                ),
        }
    )
end)