-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.BorderlessBubbleChat.BorderlessBubbleChat
-- Decompile time: 11.26 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Roact = require(Parent.Roact)
local ReactIs = require(Parent.ReactIs)
local Otter = require(Parent.Otter)
local MessageEffect = require(ExpChat.MessageEffects.MessageEffect)
local RunService = game:GetService("RunService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local BubbleChat = script:FindFirstAncestor("BubbleChat")
local getSpringFromSettings = require(BubbleChat.Helpers.getSpringFromSettings)
local sendBubbleChatRenderedTelemetry = require(BubbleChat.Helpers.sendBubbleChatRenderedTelemetry)
local getBorderlessBubbleChatAnimation = require(BubbleChat.Helpers.getBorderlessBubbleChatAnimation)
local getServerTimeNowMillis = require(BubbleChat.Helpers.getServerTimeNowMillis)
local u51 = {MessageEffect.BorderlessBubbleChat}

local function getScale(a1) -- Line: 23; types: a1: boolean
    if a1 then
        return 0.75
    end

    return 1
end

local function combineTransparencies(a1, a2) -- Line: 27; types: a1: number, a2: number
    return 1 - (1 - a1) * (1 - a2)
end

local v1 = Roact.Component:extend("BorderlessBubbleChat")
v1.defaultProps = {text = "", timestamp = 0, isDistant = false, distanceTransparency = 0}

function v1.init(a1) -- Line: 39; upvalues: Roact (val), Otter (val)
    local v1, v2 = Roact.createBinding(a1:getAnimation())
    a1.animation = v1
    a1.updateAnimation = v2
    a1.animationConnection = nil
    v1, v2 = Roact.createBinding(0)
    a1.transparency = v1
    a1.updateTransparency = v2
    a1.transparencyMotor = Otter.createSingleMotor(0)

    a1.transparencyMotor:onStep(a1.updateTransparency)

    a1.animatedTransparency = Roact.joinBindings({a1.transparency, a1.animation}):map(function(a1) -- Line: 48
        local v1 = a1[1]
        local transparency = a1[2].transparency

        return 1 - (1 - v1) * (1 - transparency)
    end)
    a1.textPosition = a1.animation:map(function(a1) -- Line: 51
        return UDim2.new(0.5, 0, 1, a1.yOffset)
    end)
    a1.animationScale = a1.animation:map(function(a1) -- Line: 54
        return a1.scale
    end)
end

function v1:getAnimation()
    -- Line: 60
    -- upvalues: getBorderlessBubbleChatAnimation (val), getServerTimeNowMillis (val), UserGameSettings (val)
    local v1 = getBorderlessBubbleChatAnimation((getServerTimeNowMillis() - self.props.receivedAtMillis) / 1000)

    if UserGameSettings.ReducedMotion then
        v1.scale = 1
        v1.yOffset = 0
    end

    return v1
end

function v1:stopAnimating() -- Line: 70
    if self.animationConnection then
        self.animationConnection:Disconnect()

        self.animationConnection = nil
    end
end

function v1.render(a1)
    -- Line: 77
    -- upvalues: sendBubbleChatRenderedTelemetry (val), u51 (val), ReactIs (val), Roact (val), getScale (val)
    if a1.props.textChatMessageInstance then
        sendBubbleChatRenderedTelemetry(a1.props.textChatMessageInstance, u51)
    end

    local distanceTransparency = a1.props.distanceTransparency

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = a1.props.timestamp,
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 1),
            Size = UDim2.fromOffset(48, 48),
        },
        {
            Scale = Roact.createElement(
                "UIScale",
                {
                    Scale = if not ReactIs.isBinding(a1.props.isDistant) then
                        if not a1.props.isDistant then 1 else 0.75
                    else
                        a1.props.isDistant:map(getScale),
                }
            ),
            Text = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    TextSize = 48,
                    AutoLocalize = false,
                    AnchorPoint = Vector2.new(0.5, 1),
                    Position = a1.textPosition,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Size = UDim2.fromOffset(0, 0),
                    Text = a1.props.text,
                    TextTransparency = if not ReactIs.isBinding(distanceTransparency) then
                        a1.animatedTransparency:map(function(a1) -- Line: 87; upvalues: distanceTransparency (val)
                            return 1 - (1 - a1) * (1 - distanceTransparency)
                        end)
                    else
                        Roact.joinBindings({a1.animatedTransparency, distanceTransparency}):map(function(a1) -- Line: 84
                            local v1 = a1[1]
                            local v2 = a1[2]

                            return 1 - (1 - v1) * (1 - v2)
                        end),
                },
                {
                    AnimationScale = Roact.createElement(
                        "UIScale",
                        {Scale = a1.animationScale}
                    ),
                }
            ),
        }
    )
end

function v1:reportFadeOut() -- Line: 124
    if self.props.onFadeOut then
        self.props.onFadeOut(self.props.messageId)
    end
end

function v1:fadeOut() -- Line: 130; upvalues: getSpringFromSettings (val)
    if self.isFadingOut then
        return
    end

    self.isFadingOut = true

    if self:getAnimation().isComplete then
        self:reportFadeOut()
        return
    end

    self.transparencyMotor:onComplete(function() -- Line: 142; upvalues: self (val)
        self:reportFadeOut()
    end)

    self.transparencyMotor:setGoal((getSpringFromSettings(self.props.chatSettings, "transparency")(1)))
end

function v1.didMount(a1) -- Line: 150; upvalues: RunService (val)
    if not a1.animation:getValue().isComplete then
        a1.animationConnection = RunService.RenderStepped:Connect(function() -- Line: 152; upvalues: a1 (val)
            local v1 = a1:getAnimation()
            a1.updateAnimation(v1)

            if v1.isComplete then
                a1:stopAnimating()
            end
        end)
    end

    if a1.props.fadingOut then
        a1:fadeOut()
    end
end

function v1.didUpdate(a1) -- Line: 166
    if a1.props.fadingOut then
        a1:fadeOut()
    end
end

function v1.willUnmount(a1) -- Line: 172
    a1:stopAnimating()
    a1.transparencyMotor:destroy()
end

return v1