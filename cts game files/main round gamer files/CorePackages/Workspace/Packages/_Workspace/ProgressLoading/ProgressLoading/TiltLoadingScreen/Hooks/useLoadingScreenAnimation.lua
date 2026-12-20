-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.TiltLoadingScreen.Hooks.useLoadingScreenAnimation
-- Decompile time: 30.01 ms

local TiltLoadingScreen = script:FindFirstAncestor("TiltLoadingScreen")
local Parent = TiltLoadingScreen.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Motion = require(Parent_2.Motion)

require(Parent.LoadingScreenMilestones.Types)

local ContentId = require(Parent.LoadingScreenMilestones.Constants).ContentId
local RunService = game:GetService("RunService")
local FFlagLoadingScreenMilestones = require(Parent_2.SharedFlags).FFlagLoadingScreenMilestones
local FFlagTiltLoadingScreenEnterExitHold = require(Parent_2.SharedFlags).FFlagTiltLoadingScreenEnterExitHold
local Constants = require(TiltLoadingScreen.Constants)
local ANIMATION = Constants.ANIMATION
local LOCKUP = Constants.LOCKUP
local TILT_DEGREES = Constants.KEYART.TILT_DEGREES
local u44 = Motion.createState({
    keyart = 0,
    frame = 0,
    title = 0,
    creator = 0,
    verified = 0,
})

local function revealed(a1, a2) -- Line: 28; upvalues: Motion (val); types: a2: number
    return Motion.createState(
        a1,
        {default = Motion.transition({duration = a2})}
    )
end

local u49 = revealed(
    {keyart = 1},
    ANIMATION.artDur
)
local u53 = revealed(
    {frame = 1},
    ANIMATION.artDur
)
local u57 = revealed(
    {title = 1},
    ANIMATION.textDur
)
local u61 = revealed(
    {creator = 1, verified = 1},
    ANIMATION.textDur
)
local u69 = Motion.createState(
    {
        keyart = 0,
        frame = 0,
        title = 0,
        creator = 0,
        verified = 0,
    },
    {default = Motion.transition({duration = ANIMATION.closeDur})}
)
local u76 = Motion.createState(
    {
        keyart = 1,
        frame = 1,
        title = 1,
        creator = 1,
        verified = 1,
    },
    {default = Motion.transition({duration = 0})}
)

local function clamp01(a1) -- Line: 57; types: a1: number
    return (math.clamp(a1, 0, 1))
end

local function scaleFromReveal(a1) -- Line: 61; types: a1: number
    return (math.min(1, (math.clamp(a1, 0, 1)) * 0.5 + 0.5))
end

local function slideFromReveal(a1, a2) -- Line: 65; types: a1: number, a2: number
    return UDim.new(0, (1 - math.clamp(a1, 0, 1)) * a2)
end

require(TiltLoadingScreen.Types)

return function(a1)
    -- Line: 80
    -- upvalues: Motion (val), u44 (val), React (val), FFlagLoadingScreenMilestones (val), u61 (val), ContentId (val)
    -- upvalues: FFlagTiltLoadingScreenEnterExitHold (val), ANIMATION (val), u57 (val), u49 (val), u53 (val), u69 (val)
    -- upvalues: u76 (val), RunService (val), TILT_DEGREES (val), scaleFromReveal (val), clamp01 (val)
    -- upvalues: slideFromReveal (val), LOCKUP (val)
    -- types: a1: table
    local u4, v1 = Motion.useMotion(u44)
    local u9 = React.useRef(v1)
    u9.current = v1
    local u15 = if not FFlagLoadingScreenMilestones then nil else React.useRef({})
    local u22 = if not FFlagLoadingScreenMilestones then
        nil
    else
        React.useRef(a1.onContentRevealComplete)

    if FFlagLoadingScreenMilestones then
        local useLayoutEffect = React.useLayoutEffect
        local v2 = {a1.onContentRevealComplete}

        useLayoutEffect(
            function() -- Line: 90; upvalues: u22 (val), a1 (val)
                if u22 then
                    u22.current = a1.onContentRevealComplete
                end

                return function() -- Line: 94; upvalues: u22 (upval)
                    if u22 then
                        u22.current = nil
                    end
                end
            end,
            v2
        )
    end

    local u36 = React.useRef(a1)
    u36.current = a1
    local u40 = React.useRef(a1.onEnterComplete)
    u40.current = a1.onEnterComplete
    local u45 = React.useRef({})
    local u49_2 = React.useRef({
        timeline = false,
        cascade = false,
        title = false,
        creator = false,
        enterComplete = false,
    })
    local v3, u54 = React.useBinding(0)
    local v4, u59 = React.useBinding(a1.reducedMotion)
    local useEffect = React.useEffect
    local v5 = {a1.reducedMotion}

    useEffect(
        function() -- Line: 113; upvalues: u59 (val), a1 (val)
            u59(a1.reducedMotion)
        end,
        v5
    )

    local function cancelScheduled() -- Line: 117; upvalues: u45 (val)
        for i, j in u45.current do
            pcall(task.cancel, j)
        end

        u45.current = {}
    end

    local function schedule(a1, a2) -- Line: 124; upvalues: u45 (val); types: a1: number, a2: function
        table.insert(u45.current, (task.delay(a1, a2)))
    end

    local function canAnimate() -- Line: 129; upvalues: u36 (val)
        local current = u36.current
        return not current.reducedMotion and not current.isDismissing
    end

    local function fireEnterComplete() -- Line: 134; upvalues: u49_2 (val), u40 (val)
        if u49_2.current.enterComplete then
            return
        end

        u49_2.current.enterComplete = true

        if u40.current then
            u40.current()
        end
    end

    local function animateContentReveal(a1, a2)
        -- Line: 144
        -- upvalues: u15 (val), u9 (val), u36 (val), u22 (val)
        -- types: a2: table
        local u2 = u15
        local u3 = {}

        for i, j in a2 do
            u2.current[j] = u3
        end

        u9.current(
            a1,
            {
                onAnimationComplete = function(a1) -- Line: 151; upvalues: u36 (upval), u22 (upval), a2 (val), u2 (val), u3 (val)
                    if a1 == true and not u36.current.isDismissing then
                        local current = if not u22 then nil else u22.current

                        if current then
                            for i, j in a2 do
                                if u2.current[j] == u3 then
                                    current(j)
                                end
                            end
                        end
                    end
                end,
            }
        )
    end

    local function startCreator()
        -- Line: 167
        -- upvalues: u49_2 (val), u36 (val), FFlagLoadingScreenMilestones (upval), animateContentReveal (val)
        -- upvalues: u61 (upval), ContentId (upval), u9 (val), FFlagTiltLoadingScreenEnterExitHold (upval)
        -- upvalues: ANIMATION (upval), fireEnterComplete (val), u45 (val)
        if not u49_2.current.creator then
            local current = u36.current

            if not current.reducedMotion and not current.isDismissing then
                u49_2.current.creator = true

                if not FFlagLoadingScreenMilestones then
                    u9.current(u61)
                else
                    animateContentReveal(
                        u61,
                        {ContentId.Creator}
                    )
                end

                if FFlagTiltLoadingScreenEnterExitHold then
                    table.insert(u45.current, (task.delay(ANIMATION.textDur, fireEnterComplete)))
                end
            end
        end
    end

    local function startTitle()
        -- Line: 182
        -- upvalues: u49_2 (val), u36 (val), FFlagLoadingScreenMilestones (upval), animateContentReveal (val)
        -- upvalues: u57 (upval), ContentId (upval), u9 (val), ANIMATION (upval), startCreator (val), u45 (val)
        if not u49_2.current.title and u36.current.contentReady then
            local current = u36.current

            if not current.reducedMotion and not current.isDismissing then
                u49_2.current.title = true

                if not FFlagLoadingScreenMilestones then
                    u9.current(u57)
                else
                    animateContentReveal(
                        u57,
                        {ContentId.Title}
                    )
                end

                table.insert(u45.current, (task.delay(ANIMATION.titleDelay, startCreator)))
            end
        end
    end

    local function startTimeline()
        -- Line: 195
        -- upvalues: u49_2 (val), u36 (val), FFlagLoadingScreenMilestones (upval), animateContentReveal (val)
        -- upvalues: u49 (upval), ContentId (upval), u9 (val), ANIMATION (upval), u53 (upval), u45 (val)
        -- upvalues: startTitle (val), FFlagTiltLoadingScreenEnterExitHold (upval), u40 (val)
        if not u49_2.current.timeline then
            local current = u36.current

            if not current.reducedMotion and not current.isDismissing then
                u49_2.current.timeline = true

                if not FFlagLoadingScreenMilestones then
                    u9.current(u49)
                else
                    animateContentReveal(
                        u49,
                        {ContentId.Thumbnail}
                    )
                end

                table.insert(
                    u45.current,
                    (task.delay(
                        ANIMATION.artDelay,
                        function() -- Line: 205; upvalues: u36 (upval), u9 (upval), u53 (upval)
                            local current = u36.current

                            if not current.reducedMotion and not current.isDismissing then
                                u9.current(u53)
                            end
                        end
                    ))
                )

                table.insert(
                    u45.current,
                    (task.delay(
                        ANIMATION.cascade,
                        function() -- Line: 210; upvalues: u49_2 (upval), startTitle (upval)
                            u49_2.current.cascade = true
                            startTitle()
                        end
                    ))
                )

                if FFlagTiltLoadingScreenEnterExitHold then
                    table.insert(
                        u45.current,
                        (task.delay(
                            ANIMATION.artDur,
                            function() -- Line: 215; upvalues: u49_2 (upval), u40 (upval)
                                if not u49_2.current.title then
                                    if u49_2.current.enterComplete then
                                        return
                                    end

                                    u49_2.current.enterComplete = true

                                    if u40.current then
                                        u40.current()
                                    end
                                end
                            end
                        ))
                    )
                end
            end
        end
    end

    local function startExitTimeline() -- Line: 223; upvalues: u9 (val), u69 (upval)
        u9.current(u69)
    end

    local function freeze() -- Line: 227; upvalues: u9 (val), Motion (upval), u4 (val)
        u9.current(
            Motion.createState(
                {
                    keyart = u4.keyart:getValue(),
                    frame = u4.frame:getValue(),
                    title = u4.title:getValue(),
                    creator = u4.creator:getValue(),
                    verified = u4.verified:getValue(),
                },
                {default = Motion.transition({duration = 0})}
            )
        )
    end

    local useEffect_2 = React.useEffect
    local v6 = {a1.contentReady, a1.isDismissing, a1.reducedMotion}

    useEffect_2(
        function()
            -- Line: 239
            -- upvalues: FFlagLoadingScreenMilestones (upval), u15 (val), a1 (val), cancelScheduled (val), u9 (val)
            -- upvalues: u44 (upval), u69 (upval), u49_2 (val), animateContentReveal (val), u76 (upval)
            -- upvalues: ContentId (upval), FFlagTiltLoadingScreenEnterExitHold (upval), u40 (val), startTimeline (val)
            -- upvalues: startTitle (val)
            if FFlagLoadingScreenMilestones and u15 then
                if a1.isDismissing or a1.reducedMotion then
                    u15.current = {}
                end
            end

            if a1.isDismissing then
                cancelScheduled()

                if a1.reducedMotion then
                    u9.current(u44)
                    return
                end

                u9.current(u69)

                return
            end

            if not a1.reducedMotion then
                startTimeline()

                if a1.contentReady and u49_2.current.cascade then
                    startTitle()
                end

                return
            end

            cancelScheduled()

            u49_2.current = {
                timeline = true,
                cascade = true,
                title = true,
                creator = true,
                enterComplete = false,
            }

            if not FFlagLoadingScreenMilestones then
                u9.current(u76)
            else
                animateContentReveal(
                    u76,
                    {ContentId.Title, ContentId.Creator, ContentId.Thumbnail}
                )
            end

            if FFlagTiltLoadingScreenEnterExitHold then
                if u49_2.current.enterComplete then
                    return
                end

                u49_2.current.enterComplete = true

                if u40.current then
                    u40.current()
                end
            end
        end,
        v6
    )

    local useEffect_3 = React.useEffect
    v6 = {a1.isDismissing, a1.reducedMotion}

    useEffect_3(
        function() -- Line: 269; upvalues: a1 (val), RunService (upval), u54 (val)
            if not a1.reducedMotion and not a1.isDismissing then
                local u5 = os.clock()
                local u11 = RunService.Heartbeat:Connect(function() -- Line: 275; upvalues: u54 (upval), u5 (val)
                    u54(os.clock() - u5)
                end)

                return function() -- Line: 279; upvalues: u11 (val)
                    u11:Disconnect()
                end
            end
        end,
        v6
    )

    React.useEffect(
        function()
            -- Line: 284
            -- upvalues: FFlagLoadingScreenMilestones (upval), u15 (val), cancelScheduled (val), freeze (val)
            return function()
                -- Line: 285
                -- upvalues: FFlagLoadingScreenMilestones (upval), u15 (upval), cancelScheduled (upval), freeze (upval)
                if FFlagLoadingScreenMilestones and u15 then
                    u15.current = {}
                end

                cancelScheduled()
                freeze()
            end
        end,
        {}
    )

    local v7 = React.useRef(nil)

    if v7.current == nil then
        v7.current = {
            keyart = {
                rotation = u4.keyart:map(function(a1) -- Line: 298; upvalues: TILT_DEGREES (upval); types: a1: number
                    return TILT_DEGREES * math.clamp(a1, 0, 1)
                end),
                sizeScale = u4.keyart:map(scaleFromReveal),
                coverTransparency = u4.keyart:map(clamp01),
            },
            frame = {
                rotation = (React.joinBindings({reveal = u4.frame, elapsed = v3, shouldReduceMotion = v4})):map(function(a1)
                    -- Line: 309
                    -- upvalues: ANIMATION (upval), TILT_DEGREES (upval)
                    local reveal = a1.reveal
                    local v1 = 0

                    if not a1.shouldReduceMotion then
                        v1 = (math.sin(a1.elapsed * ANIMATION.wobbleSpeed * 2 * 3.141592653589793 * 0.28 + 0.9))
                            * ANIMATION.wobbleAngle
                            * 1.4
                            * math.clamp(reveal, 0, 1)
                    end

                    return -TILT_DEGREES * reveal + v1
                end),
                sizeScale = u4.frame:map(scaleFromReveal),
                groupTransparency = u4.frame:map(function(a1) -- Line: 323; types: a1: number
                    return (math.min(1, (1 - (math.clamp(a1, 0, 1))) * 2))
                end),
            },
            title = {
                reveal = u4.title,
                slide = u4.title:map(function(a1)
                    -- Line: 329
                    -- upvalues: slideFromReveal (upval), LOCKUP (upval)
                    -- types: a1: number
                    return slideFromReveal(a1, LOCKUP.TITLE_SLIDE)
                end),
            },
            creator = {
                reveal = u4.creator,
                slide = u4.creator:map(function(a1)
                    -- Line: 335
                    -- upvalues: slideFromReveal (upval), LOCKUP (upval)
                    -- types: a1: number
                    return slideFromReveal(a1, LOCKUP.SUB_SLIDE)
                end),
            },
            verified = {reveal = u4.verified},
        }
    end

    return v7.current
end