-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Emote.EmoteHelper
-- Decompile time: 3.79 ms

local waitForEmoteEventInternal
local u0 = {}
local CorePackages = game:GetService("CorePackages")
local u16 = (require(CorePackages.Workspace.Packages.CoreScriptsInitializer)).CoreLogger:new(script.Name)
local FFlagEmoteHelperInjectableWait = require(script.Parent.Flags.FFlagEmoteHelperInjectableWait)
u0.EMOTE_LOOP_TRANSITION_WAIT_TIME = 0.3
u0.EMOTE_LOOP_WAIT_TIMEOUT = 5
u0.wait = if not FFlagEmoteHelperInjectableWait then nil else wait
u0.LegacyDefaultEmotes = {
    wave = true,
    point = true,
    dance = true,
    dance2 = true,
    dance3 = true,
    laugh = true,
    cheer = true,
}

local function clearConnection(a1) -- Line: 27
    if a1 then
        a1:Disconnect()
    end
end

function u0.getAnyActiveDefaultChatTriggeredEmoteTrack(a1) -- Line: 36; upvalues: u0 (val)
    if not a1.Character then
        return nil
    end

    local Humanoid = a1.Character:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        return nil
    end

    local Animator = Humanoid:FindFirstChildOfClass("Animator")

    if not Animator then
        return nil
    end

    for k, v in pairs((Animator:GetPlayingAnimationTracks())) do
        if v.Animation
            and v.Animation.Parent
            and v:IsA("AnimationTrack")
            and u0.LegacyDefaultEmotes[v.Animation.Parent.Name]
            and v.IsPlaying then
            return v
        end
    end

    return nil
end

function waitForEmoteEventInternal(a1, a2, a3, a4)
    -- Line: 69
    -- upvalues: u16 (val), u0 (val), FFlagEmoteHelperInjectableWait (val), waitForEmoteEventInternal (val)
    -- types: a2: userdata
    local BindableEvent = Instance.new("BindableEvent")
    local u8 = os.clock()
    local u9 = true

    local function v1() -- Line: 78; upvalues: u9 (ref), BindableEvent (val)
        if u9 and BindableEvent then
            u9 = false
            BindableEvent:Fire()
        end
    end

    local v2 = a2.Stopped:Connect(function() -- Line: 86; upvalues: u16 (upval), u9 (ref), BindableEvent (val)
        u16:trace("EmoteHelper.waitForEmoteEventInternal: Stopped")

        if u9 and BindableEvent then
            u9 = false
            BindableEvent:Fire()
        end
    end)
    local v3 = a2.KeyframeReached:Connect(function(a1)
        -- Line: 96
        -- upvalues: a2 (val), a3 (val), u16 (upval), u9 (ref), BindableEvent (val), u8 (ref)
        if a1 ~= "End" then
            u8 = os.clock()
            return
        end

        if a2.Looped and not a3 then
            u8 = os.clock()
            return
        end

        u16:trace("EmoteHelper.waitForEmoteEventInternal: KeyframeReached")

        if u9 and BindableEvent then
            u9 = false
            BindableEvent:Fire()
        end
    end)

    task.spawn(function()
        -- Line: 107
        -- upvalues: u8 (ref), u9 (ref), u0 (upval), FFlagEmoteHelperInjectableWait (upval), u16 (upval)
        -- upvalues: BindableEvent (val)
        local v1 = os.clock() - u8

        while u9 do
            if not (v1 < u0.EMOTE_LOOP_WAIT_TIMEOUT) then
                break
            end

            if not FFlagEmoteHelperInjectableWait then
                wait(u0.EMOTE_LOOP_WAIT_TIMEOUT - v1)
            else
                u0.wait(u0.EMOTE_LOOP_WAIT_TIMEOUT - v1)
            end

            v1 = os.clock() - u8
        end

        if u9 then
            u16:trace("EmoteHelper.waitForEmoteEventInternal: Timeout!")

            if u9 and BindableEvent then
                u9 = false
                BindableEvent:Fire()
            end
        end
    end)

    BindableEvent.Event:Wait()
    BindableEvent:Destroy()

    if v2 then
        v2:Disconnect()
    end

    if v3 then
        v3:Disconnect()
    end

    if a3 then
        if not FFlagEmoteHelperInjectableWait then
            wait(u0.EMOTE_LOOP_TRANSITION_WAIT_TIME)
        else
            u0.wait(u0.EMOTE_LOOP_TRANSITION_WAIT_TIME)
        end

        local v4 = u0.getAnyActiveDefaultChatTriggeredEmoteTrack(a1)

        if v4 then
            waitForEmoteEventInternal(a1, v4, a3, a4)
        elseif a4 then
            a4()
        end
    elseif a4 then
        a4()
    end
end

function u0.createEmoteFinishEvent(a1, a2, a3) -- Line: 153; upvalues: waitForEmoteEventInternal (val)
    local BindableEvent = Instance.new("BindableEvent")
    task.spawn(
        waitForEmoteEventInternal,
        a1,
        a2,
        a3,
        function() -- Line: 158; upvalues: BindableEvent (val)
            BindableEvent:Fire()
            BindableEvent:Destroy()
        end
    )

    return BindableEvent.Event
end

return u0