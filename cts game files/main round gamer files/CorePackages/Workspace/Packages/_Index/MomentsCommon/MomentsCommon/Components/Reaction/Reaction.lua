-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Components.Reaction.Reaction
-- Decompile time: 6.81 ms

local RunService = game:GetService("RunService")
local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Image = Foundation.Image

require(MomentsCommon.Enums.ReactionSize)
require(MomentsCommon.Enums.ReactionType)

local AnimationData = require(script.Parent.AnimationData)
local ReactionAnimation = require(script.Parent.ReactionAnimation)
local ReactionAssets = require(script.Parent.ReactionAssets)
local u41 = {}

local function warnMissingAnimation(a1) -- Line: 47; upvalues: u41 (val); types: a1: string
    if u41[a1] then
        return
    end

    warn((("Reaction animation missing for %*"):format(a1)))

    u41[a1] = true
end

local function getStaticImageData(a1, a2) -- Line: 56; upvalues: ReactionAssets (val)
    local v1 = ReactionAssets.getStaticImageUri(a1, a2)

    if v1 == nil then
        return nil
    end

    return {
        Image = v1,
        ImageRectSize = Vector2.new(0, 0),
        ImageRectOffset = Vector2.new(0, 0),
    }
end

local function setFrame(a1, a2, a3, a4, a5)
    -- Line: 68
    -- upvalues: ReactionAnimation (val)
    -- types: a2: number, a3: table, a4: function, a5: function
    local v1 = ReactionAnimation.getFrameRect(a1, a2)
    a3.current = v1.frameIndex

    a4(v1.offset)
    a5(v1.size)
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 81
        -- upvalues: ReactionAssets (val), AnimationData (val), React (val), getStaticImageData (val)
        -- upvalues: ReactionAnimation (val), u41 (val), RunService (val), Image (val)
        -- types: a1: table
        local u5 = ReactionAssets.getAssetKey(a1.reactionType)
        local u9 = if u5 == nil then nil else AnimationData(u5)
        local useMemo = React.useMemo
        local v1 = {a1.reactionType, a1.size}
        local u17 = useMemo(
            function() -- Line: 84; upvalues: getStaticImageData (upval), a1 (val)
                return (getStaticImageData(a1.reactionType, a1.size))
            end,
            v1
        )
        local v2 = ReactionAssets.getSizePixels(a1.size)
        local u26 = false

        if u5 ~= nil then
            u26 = u9 ~= nil
        end

        local v3, u31 = React.useState(false)
        local isPlaying = if a1.isPlaying == nil then v3 else a1.isPlaying
        local u39 = isPlaying and u26
        local ImageRectOffset = if u17 == nil then Vector2.zero else u17.ImageRectOffset
        local ImageRectSize = if u17 == nil then Vector2.zero else u17.ImageRectSize
        local v4, u53 = React.useBinding(ImageRectOffset)
        local v5, u59 = React.useBinding(ImageRectSize)
        local u63 = React.useRef(1)
        local u67 = React.useRef(0)
        local u71 = React.useRef(false)
        local useEffect = React.useEffect
        local v6 = {u39, u9, u17, a1.reactionType, isPlaying, a1.loop, u26, u5}

        useEffect(
            function()
                -- Line: 104
                -- upvalues: u39 (val), u9 (val), u67 (val), u71 (val), u63 (val), u53 (val), u59 (val)
                -- upvalues: ReactionAnimation (upval), u17 (val), isPlaying (val), u26 (val), u5 (val), a1 (val)
                -- upvalues: u41 (upval)
                if not u39 then
                    if u17 ~= nil then
                        u67.current = 0
                        u71.current = false
                        u63.current = 1

                        u53(u17.ImageRectOffset)
                        u59(u17.ImageRectSize)
                    end
                elseif u9 ~= nil then
                    u67.current = 0
                    u71.current = false
                    local v1 = ReactionAnimation.getFrameRect(u9, 1)
                    u63.current = v1.frameIndex

                    u53(v1.offset)
                    u59(v1.size)
                elseif u17 ~= nil then
                    u67.current = 0
                    u71.current = false
                    u63.current = 1

                    u53(u17.ImageRectOffset)
                    u59(u17.ImageRectSize)
                end

                if isPlaying and not u26 then
                    local v2 = u5 or tostring(a1.reactionType)

                    if u41[v2] then
                        return
                    end

                    warn((("Reaction animation missing for %*"):format(v2)))

                    u41[v2] = true
                end
            end,
            v6
        )

        local useEffect_2 = React.useEffect
        v6 = {u39, u9, a1.loop}

        useEffect_2(
            function()
                -- Line: 133
                -- upvalues: u39 (val), u9 (val), RunService (upval), u71 (val), u67 (val), a1 (val)
                -- upvalues: ReactionAnimation (upval), u63 (val), u53 (val), u59 (val), u31 (val)
                if u39 and u9 ~= nil then
                    local u7 = RunService.Heartbeat:Connect(function(a1_2)
                        -- Line: 138
                        -- upvalues: u71 (upval), u67 (upval), a1 (upval), ReactionAnimation (upval), u9 (upval)
                        -- upvalues: u63 (upval), u53 (upval), u59 (upval), u31 (upval)
                        -- types: a1_2: number
                        local v1, v2, v3, v4

                        if u71.current then
                            return
                        end

                        local v5 = u67
                        v5.current = v5.current + a1_2

                        if not a1.loop then
                            local current = u67.current

                            if ReactionAnimation.getDurationSeconds(u9) <= current then
                                v1 = u63
                                v2 = u53
                                v3 = u59
                                v4 = ReactionAnimation.getFrameRect(u9, u9.frameCount)
                                v1.current = v4.frameIndex

                                v2(v4.offset)
                                v3(v4.size)

                                u71.current = true
                                u31(false)

                                return
                            end
                        end

                        local getFrameIndex = ReactionAnimation.getFrameIndex
                        local current_2 = u67.current
                        v2 = a1.loop == true
                        v5 = getFrameIndex(u9, current_2, v2)

                        if v5 ~= u63.current then
                            v1 = u63
                            v2 = u53
                            v3 = u59
                            v4 = ReactionAnimation.getFrameRect(u9, v5)
                            v1.current = v4.frameIndex

                            v2(v4.offset)
                            v3(v4.size)
                        end
                    end)
                    return function() -- Line: 159; upvalues: u7 (val)
                        u7:Disconnect()
                    end
                end

                return nil
            end,
            v6
        )

        local useImperativeHandle = React.useImperativeHandle
        local v7 = {a1.isPlaying}

        useImperativeHandle(
            a2,
            function() -- Line: 164; upvalues: a1 (val), u31 (val)
                return {
                    start = function() -- Line: 166; upvalues: a1 (upval), u31 (upval)
                        if a1.isPlaying == nil then
                            u31(true)
                        end
                    end,
                    stop = function() -- Line: 171; upvalues: a1 (upval), u31 (upval)
                        if a1.isPlaying == nil then
                            u31(false)
                        end
                    end,
                }
            end,
            v7
        )

        local Image_2 = if not u39 then
            if u17 == nil then nil else u17.Image
        else
            if u5 == nil then
                if u17 == nil then nil else u17.Image
            else
                ReactionAssets.getAnimatedImageUri(u5)

        if Image_2 ~= nil and v2 ~= nil then
            return React.createElement(
                Image,
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = a1.AnchorPoint,
                    Image = Image_2,
                    LayoutOrder = a1.LayoutOrder,
                    Position = a1.Position,
                    ScaleType = Enum.ScaleType.Fit,
                    Size = UDim2.fromOffset(v2, v2),
                    Visible = a1.Visible,
                    ZIndex = a1.ZIndex,
                    scale = a1.scale,
                    imageRect = {offset = v4, size = v5},
                    imageStyle = a1.imageStyle,
                    testId = a1.testId,
                }
            )
        end

        return nil
    end)
)