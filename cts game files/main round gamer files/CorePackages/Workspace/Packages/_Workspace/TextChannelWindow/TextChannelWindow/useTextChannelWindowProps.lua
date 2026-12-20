-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.useTextChannelWindowProps
-- Decompile time: 15.91 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local useEventConnection = require(Parent.ReactUtils).useEventConnection
local FFlagExpChatTextChannelWindowFontOverride = require(script.Parent.Flags.FFlagExpChatTextChannelWindowFontOverride)
local EngineFeatureTextChannelWindowShowAvatars = require(script.Parent.Flags.EngineFeatureTextChannelWindowShowAvatars)
local FFlagExpChatMessageListInlineMetrics = (require(Parent.ChatUIPrimitives)).Flags.FFlagExpChatMessageListInlineMetrics

local function resolveTarget(a1) -- Line: 29; types: a1: userdata
    local Target = a1.Target

    if Target and Target:IsA("TextChannel") then
        return Target
    end

    return nil
end

local function resolveFontOverride(a1)
    -- Line: 39
    -- upvalues: FFlagExpChatTextChannelWindowFontOverride (val)
    -- types: a1: userdata
    if not FFlagExpChatTextChannelWindowFontOverride or a1.UseDefaultFont then
        return nil
    end

    return a1.FontFace
end

local function resolveShowAvatars(a1)
    -- Line: 51
    -- upvalues: EngineFeatureTextChannelWindowShowAvatars (val)
    -- types: a1: userdata
    if not EngineFeatureTextChannelWindowShowAvatars then
        return false
    end

    return a1.ShowAvatars == true
end

return function(a1)
    -- Line: 58
    -- upvalues: React (val), useEventConnection (val), FFlagExpChatTextChannelWindowFontOverride (val)
    -- upvalues: FFlagExpChatMessageListInlineMetrics (val), EngineFeatureTextChannelWindowShowAvatars (val)
    -- types: a1: userdata
    local v1, u5 = React.useState(function() -- Line: 59; upvalues: a1 (val)
        local Target = a1.Target

        if Target and Target:IsA("TextChannel") then
            return Target
        end

        return nil
    end)
    local v2, u10 = React.useState(function() -- Line: 63; upvalues: a1 (val)
        return a1.BackgroundColor3
    end)
    local u14 = React.useRef(v1)
    local v3 = {a1}

    useEventConnection(
        a1:GetPropertyChangedSignal("Target"),
        function() -- Line: 69; upvalues: a1 (val), u14 (val), u5 (val)
            local v1
            local Target = a1.Target
            u14.current = if not Target then
                nil
            else
                if not Target:IsA("TextChannel") then nil else Target

            u5(v1)
        end,
        v3
    )

    v3 = {a1}
    useEventConnection(
        a1:GetPropertyChangedSignal("BackgroundColor3"),
        function() -- Line: 76; upvalues: u10 (val), a1 (val)
            u10(a1.BackgroundColor3)
        end,
        v3
    )

    local v4 = nil

    if FFlagExpChatTextChannelWindowFontOverride then
        local v5
        v5, v3 = React.useState(function()
            -- Line: 84
            -- upvalues: a1 (val), FFlagExpChatTextChannelWindowFontOverride (upval)
            if not FFlagExpChatTextChannelWindowFontOverride or a1.UseDefaultFont then
                return nil
            end

            return a1.FontFace
        end)
        v4 = v5
        local u42 = v3
        local v6 = {a1}

        useEventConnection(
            a1:GetPropertyChangedSignal("FontFace"),
            function() -- Line: 89; upvalues: u42 (ref), a1 (val), FFlagExpChatTextChannelWindowFontOverride (upval)
                u42(if FFlagExpChatTextChannelWindowFontOverride then if not a1.UseDefaultFont then a1.FontFace else nil else nil)
            end,
            v6
        )

        v6 = {a1}
        useEventConnection(
            a1:GetPropertyChangedSignal("UseDefaultFont"),
            function() -- Line: 94; upvalues: u42 (ref), a1 (val), FFlagExpChatTextChannelWindowFontOverride (upval)
                u42(if FFlagExpChatTextChannelWindowFontOverride then if not a1.UseDefaultFont then a1.FontFace else nil else nil)
            end,
            v6
        )
    end

    local v7 = false

    if FFlagExpChatMessageListInlineMetrics and EngineFeatureTextChannelWindowShowAvatars then
        local v8
        v3, v8 = React.useState(function()
            -- Line: 103
            -- upvalues: a1 (val), EngineFeatureTextChannelWindowShowAvatars (upval)
            if not EngineFeatureTextChannelWindowShowAvatars then
                return false
            end

            return a1.ShowAvatars == true
        end)
        v7 = v3
        local u72 = v8
        local v9 = {a1}

        useEventConnection(
            a1:GetPropertyChangedSignal("ShowAvatars"),
            function() -- Line: 110; upvalues: u72 (ref), a1 (val), EngineFeatureTextChannelWindowShowAvatars (upval)
                u72(if EngineFeatureTextChannelWindowShowAvatars then a1.ShowAvatars == true else false)
            end,
            v9
        )
    end

    return {target = v1, backgroundColor = v2, fontOverride = v4, showAvatars = v7}
end