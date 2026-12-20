-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Utility.CanPlayEmotes
-- Decompile time: 32.10 ms

local v1, v2
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

    LocalPlayer = Players.LocalPlayer
end

local u14 = {Value = false}
u14.ChangedEvent = Instance.new("BindableEvent")

local function getAnimateScript(a1) -- Line: 15
    if not a1 then
        return nil
    end

    local Animate = a1:FindFirstChild("Animate")

    if Animate and Animate:IsA("LocalScript") then
        return Animate
    end

    if Animate and Animate:IsA("Script") and Animate.RunContext == Enum.RunContext.Client then
        return Animate
    end

    return nil
end

local function getPlayEmoteBindable(a1) -- Line: 31
    local v1

    if a1 then
        local Animate = a1:FindFirstChild("Animate")
        v1 = if not Animate then
            if not Animate then
                nil
            else
                if not Animate:IsA("Script") then
                    nil
                else
                    if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
        else
            if not Animate:IsA("LocalScript") then
                if not Animate then
                    nil
                else
                    if not Animate:IsA("Script") then
                        nil
                    else
                        if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
            else
                Animate
    else
        v1 = nil
    end

    if not v1 then
        return nil
    end

    local PlayEmote = v1:FindFirstChild("PlayEmote")

    if PlayEmote and PlayEmote:IsA("BindableFunction") then
        return PlayEmote
    end

    return nil
end

local function getCanPlayEmotes(a1) -- Line: 45
    local v1, v2

    if a1 then
        local Animate = a1:FindFirstChild("Animate")
        v2 = if not Animate then
            if not Animate then
                nil
            else
                if not Animate:IsA("Script") then
                    nil
                else
                    if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
        else
            if not Animate:IsA("LocalScript") then
                if not Animate then
                    nil
                else
                    if not Animate:IsA("Script") then
                        nil
                    else
                        if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
            else
                Animate
    else
        v2 = nil
    end

    if v2 then
        local PlayEmote = v2:FindFirstChild("PlayEmote")
        v1 = if not PlayEmote then
            nil
        else
            if not PlayEmote:IsA("BindableFunction") then nil else PlayEmote
    else
        v1 = nil
    end

    return v1 ~= nil
end

local u21 = nil
local u22 = nil
local u23 = nil

local function disconnectListeners() -- Line: 52; upvalues: u21 (ref), u22 (ref), u23 (ref)
    if u21 then
        u21:Disconnect()

        u21 = nil
    end

    if u22 then
        u22:Disconnect()

        u22 = nil
    end

    if u23 then
        u23:Disconnect()

        u23 = nil
    end
end

local u25 = nil

local function checkUpdate(a1) -- Line: 71; upvalues: u14 (val), u25 (ref)
    local v1, v2

    if a1 then
        local Animate = a1:FindFirstChild("Animate")
        v2 = if not Animate then
            if not Animate then
                nil
            else
                if not Animate:IsA("Script") then
                    nil
                else
                    if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
        else
            if not Animate:IsA("LocalScript") then
                if not Animate then
                    nil
                else
                    if not Animate:IsA("Script") then
                        nil
                    else
                        if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
            else
                Animate
    else
        v2 = nil
    end

    if v2 then
        local PlayEmote = v2:FindFirstChild("PlayEmote")
        v1 = if not PlayEmote then
            nil
        else
            if not PlayEmote:IsA("BindableFunction") then nil else PlayEmote
    else
        v1 = nil
    end

    local v3 = v1 ~= nil

    if u14.Value ~= v3 then
        u14.Value = v3
        u14.ChangedEvent:Fire(v3)
    end

    u25(v3, a1)
end

local function connectAnimateAddedListener(a1) -- Line: 82; upvalues: u14 (val), u25 (ref), u21 (ref)
    local v1, v2, v3

    if a1 then
        local Animate = a1:FindFirstChild("Animate")
        v1 = if not Animate then
            if not Animate then
                nil
            else
                if not Animate:IsA("Script") then
                    nil
                else
                    if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
        else
            if not Animate:IsA("LocalScript") then
                if not Animate then
                    nil
                else
                    if not Animate:IsA("Script") then
                        nil
                    else
                        if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
            else
                Animate
    else
        v1 = nil
    end

    if not v1 then
        u21 = a1.ChildAdded:Connect(function(a1_2) -- Line: 89; upvalues: a1 (val), u14 (upval), u25 (upval)
            local v1 = a1_2:IsA("LocalScript")
                or a1_2:IsA("Script") and a1_2.RunContext == Enum.RunContext.Client

            if v1 and a1_2.Name == "Animate" then
                local v2, v3
                local v4 = a1

                if v4 then
                    local Animate = v4:FindFirstChild("Animate")
                    v3 = if not Animate then
                        if not Animate then
                            nil
                        else
                            if not Animate:IsA("Script") then
                                nil
                            else
                                if Animate.RunContext ~= Enum.RunContext.Client then
                                    nil
                                else
                                    Animate
                    else
                        if not Animate:IsA("LocalScript") then
                            if not Animate then
                                nil
                            else
                                if not Animate:IsA("Script") then
                                    nil
                                else
                                    if Animate.RunContext ~= Enum.RunContext.Client then
                                        nil
                                    else
                                        Animate
                        else
                            Animate
                else
                    v3 = nil
                end

                if v3 then
                    local PlayEmote = v3:FindFirstChild("PlayEmote")
                    v2 = if not PlayEmote then
                        nil
                    else
                        if not PlayEmote:IsA("BindableFunction") then nil else PlayEmote
                else
                    v2 = nil
                end

                local v5 = v2 ~= nil

                if u14.Value ~= v5 then
                    u14.Value = v5
                    u14.ChangedEvent:Fire(v5)
                end

                u25(v5, v4)
            end
        end)
        return
    end

    if a1 then
        local Animate_2 = a1:FindFirstChild("Animate")
        v3 = if not Animate_2 then
            if not Animate_2 then
                nil
            else
                if not Animate_2:IsA("Script") then
                    nil
                else
                    if Animate_2.RunContext ~= Enum.RunContext.Client then nil else Animate_2
        else
            if not Animate_2:IsA("LocalScript") then
                if not Animate_2 then
                    nil
                else
                    if not Animate_2:IsA("Script") then
                        nil
                    else
                        if Animate_2.RunContext ~= Enum.RunContext.Client then
                            nil
                        else
                            Animate_2
            else
                Animate_2
    else
        v3 = nil
    end

    if v3 then
        local PlayEmote = v3:FindFirstChild("PlayEmote")
        v2 = if not PlayEmote then
            nil
        else
            if not PlayEmote:IsA("BindableFunction") then nil else PlayEmote
    else
        v2 = nil
    end

    local v4 = v2 ~= nil

    if u14.Value ~= v4 then
        u14.Value = v4
        u14.ChangedEvent:Fire(v4)
    end

    u25(v4, a1)
end

local function connectPlayEmoteAddedListener(a1, a2) -- Line: 98; upvalues: u14 (val), u25 (ref), u22 (ref)
    local v1, v2, v3, v4

    if a1 then
        local Animate = a1:FindFirstChild("Animate")
        v2 = if not Animate then
            if not Animate then
                nil
            else
                if not Animate:IsA("Script") then
                    nil
                else
                    if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
        else
            if not Animate:IsA("LocalScript") then
                if not Animate then
                    nil
                else
                    if not Animate:IsA("Script") then
                        nil
                    else
                        if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
            else
                Animate
    else
        v2 = nil
    end

    if v2 then
        local PlayEmote = v2:FindFirstChild("PlayEmote")
        v1 = if not PlayEmote then
            nil
        else
            if not PlayEmote:IsA("BindableFunction") then nil else PlayEmote
    else
        v1 = nil
    end

    if not v1 then
        u22 = a2.ChildAdded:Connect(function(a1_2) -- Line: 105; upvalues: a1 (val), u14 (upval), u25 (upval)
            if a1_2:IsA("BindableFunction") and a1_2.Name == "PlayEmote" then
                local v1, v2
                local v3 = a1

                if v3 then
                    local Animate = v3:FindFirstChild("Animate")
                    v2 = if not Animate then
                        if not Animate then
                            nil
                        else
                            if not Animate:IsA("Script") then
                                nil
                            else
                                if Animate.RunContext ~= Enum.RunContext.Client then
                                    nil
                                else
                                    Animate
                    else
                        if not Animate:IsA("LocalScript") then
                            if not Animate then
                                nil
                            else
                                if not Animate:IsA("Script") then
                                    nil
                                else
                                    if Animate.RunContext ~= Enum.RunContext.Client then
                                        nil
                                    else
                                        Animate
                        else
                            Animate
                else
                    v2 = nil
                end

                if v2 then
                    local PlayEmote = v2:FindFirstChild("PlayEmote")
                    v1 = if not PlayEmote then
                        nil
                    else
                        if not PlayEmote:IsA("BindableFunction") then nil else PlayEmote
                else
                    v1 = nil
                end

                local v4 = v1 ~= nil

                if u14.Value ~= v4 then
                    u14.Value = v4
                    u14.ChangedEvent:Fire(v4)
                end

                u25(v4, v3)
            end
        end)
        return
    end

    if a1 then
        local Animate_2 = a1:FindFirstChild("Animate")
        v4 = if not Animate_2 then
            if not Animate_2 then
                nil
            else
                if not Animate_2:IsA("Script") then
                    nil
                else
                    if Animate_2.RunContext ~= Enum.RunContext.Client then nil else Animate_2
        else
            if not Animate_2:IsA("LocalScript") then
                if not Animate_2 then
                    nil
                else
                    if not Animate_2:IsA("Script") then
                        nil
                    else
                        if Animate_2.RunContext ~= Enum.RunContext.Client then
                            nil
                        else
                            Animate_2
            else
                Animate_2
    else
        v4 = nil
    end

    if v4 then
        local PlayEmote_2 = v4:FindFirstChild("PlayEmote")
        v3 = if not PlayEmote_2 then
            nil
        else
            if not PlayEmote_2:IsA("BindableFunction") then nil else PlayEmote_2
    else
        v3 = nil
    end

    v2 = v3 ~= nil

    if u14.Value ~= v2 then
        u14.Value = v2
        u14.ChangedEvent:Fire(v2)
    end

    u25(v2, a1)
end

local function connectPlayEmoteRemovedListener(a1) -- Line: 112; upvalues: u14 (val), u25 (ref), u23 (ref)
    local u31, v1, v2, v3

    if a1 then
        local Animate = a1:FindFirstChild("Animate")
        v1 = if not Animate then
            if not Animate then
                nil
            else
                if not Animate:IsA("Script") then
                    nil
                else
                    if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
        else
            if not Animate:IsA("LocalScript") then
                if not Animate then
                    nil
                else
                    if not Animate:IsA("Script") then
                        nil
                    else
                        if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
            else
                Animate
    else
        v1 = nil
    end

    if v1 then
        local PlayEmote = v1:FindFirstChild("PlayEmote")
        u31 = if not PlayEmote then
            nil
        else
            if not PlayEmote:IsA("BindableFunction") then nil else PlayEmote
    else
        u31 = nil
    end

    if u31 then
        u23 = u31.AncestryChanged:Connect(function(a1_2, a2)
            -- Line: 119
            -- upvalues: u31 (val), a1 (val), u14 (upval), u25 (upval)
            if not a2 or not u31:IsDescendantOf(a1) then
                local v1, v2
                local v3 = a1

                if v3 then
                    local Animate = v3:FindFirstChild("Animate")
                    v2 = if not Animate then
                        if not Animate then
                            nil
                        else
                            if not Animate:IsA("Script") then
                                nil
                            else
                                if Animate.RunContext ~= Enum.RunContext.Client then
                                    nil
                                else
                                    Animate
                    else
                        if not Animate:IsA("LocalScript") then
                            if not Animate then
                                nil
                            else
                                if not Animate:IsA("Script") then
                                    nil
                                else
                                    if Animate.RunContext ~= Enum.RunContext.Client then
                                        nil
                                    else
                                        Animate
                        else
                            Animate
                else
                    v2 = nil
                end

                if v2 then
                    local PlayEmote = v2:FindFirstChild("PlayEmote")
                    v1 = if not PlayEmote then
                        nil
                    else
                        if not PlayEmote:IsA("BindableFunction") then nil else PlayEmote
                else
                    v1 = nil
                end

                local v4 = v1 ~= nil

                if u14.Value ~= v4 then
                    u14.Value = v4
                    u14.ChangedEvent:Fire(v4)
                end

                u25(v4, v3)
            end
        end)
        return
    end

    if a1 then
        local Animate_2 = a1:FindFirstChild("Animate")
        v3 = if not Animate_2 then
            if not Animate_2 then
                nil
            else
                if not Animate_2:IsA("Script") then
                    nil
                else
                    if Animate_2.RunContext ~= Enum.RunContext.Client then nil else Animate_2
        else
            if not Animate_2:IsA("LocalScript") then
                if not Animate_2 then
                    nil
                else
                    if not Animate_2:IsA("Script") then
                        nil
                    else
                        if Animate_2.RunContext ~= Enum.RunContext.Client then
                            nil
                        else
                            Animate_2
            else
                Animate_2
    else
        v3 = nil
    end

    if v3 then
        local PlayEmote_2 = v3:FindFirstChild("PlayEmote")
        v2 = if not PlayEmote_2 then
            nil
        else
            if not PlayEmote_2:IsA("BindableFunction") then nil else PlayEmote_2
    else
        v2 = nil
    end

    v1 = v2 ~= nil

    if u14.Value ~= v1 then
        u14.Value = v1
        u14.ChangedEvent:Fire(v1)
    end

    u25(v1, a1)
end

function u25(a1, a2) -- Line: 126; upvalues: u21 (ref), u22 (ref), u23 (ref), u14 (val), u25 (ref)
    local v1, v2, v3, v4, v5

    if u21 then
        u21:Disconnect()

        u21 = nil
    end

    if u22 then
        u22:Disconnect()

        u22 = nil
    end

    if u23 then
        u23:Disconnect()

        u23 = nil
    end

    if not a2 then
        return
    end

    if a1 then
        local u56

        if a2 then
            local Animate = a2:FindFirstChild("Animate")
            v2 = if not Animate then
                if not Animate then
                    nil
                else
                    if not Animate:IsA("Script") then
                        nil
                    else
                        if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
            else
                if not Animate:IsA("LocalScript") then
                    if not Animate then
                        nil
                    else
                        if not Animate:IsA("Script") then
                            nil
                        else
                            if Animate.RunContext ~= Enum.RunContext.Client then
                                nil
                            else
                                Animate
                else
                    Animate
        else
            v2 = nil
        end

        if v2 then
            local PlayEmote = v2:FindFirstChild("PlayEmote")
            u56 = if not PlayEmote then
                nil
            else
                if not PlayEmote:IsA("BindableFunction") then nil else PlayEmote
        else
            u56 = nil
        end

        if u56 then
            u23 = u56.AncestryChanged:Connect(function(a1, a2_2)
                -- Line: 119
                -- upvalues: u56 (val), a2 (val), u14 (upval), u25 (upval)
                if not a2_2 or not u56:IsDescendantOf(a2) then
                    local v1, v2
                    local v3 = a2

                    if v3 then
                        local Animate = v3:FindFirstChild("Animate")
                        v2 = if not Animate then
                            if not Animate then
                                nil
                            else
                                if not Animate:IsA("Script") then
                                    nil
                                else
                                    if Animate.RunContext ~= Enum.RunContext.Client then
                                        nil
                                    else
                                        Animate
                        else
                            if not Animate:IsA("LocalScript") then
                                if not Animate then
                                    nil
                                else
                                    if not Animate:IsA("Script") then
                                        nil
                                    else
                                        if Animate.RunContext ~= Enum.RunContext.Client then
                                            nil
                                        else
                                            Animate
                            else
                                Animate
                    else
                        v2 = nil
                    end

                    if v2 then
                        local PlayEmote = v2:FindFirstChild("PlayEmote")
                        v1 = if not PlayEmote then
                            nil
                        else
                            if not PlayEmote:IsA("BindableFunction") then nil else PlayEmote
                    else
                        v1 = nil
                    end

                    local v4 = v1 ~= nil

                    if u14.Value ~= v4 then
                        u14.Value = v4
                        u14.ChangedEvent:Fire(v4)
                    end

                    u25(v4, v3)
                end
            end)
            return
        end

        if a2 then
            local Animate_2 = a2:FindFirstChild("Animate")
            v4 = if not Animate_2 then
                if not Animate_2 then
                    nil
                else
                    if not Animate_2:IsA("Script") then
                        nil
                    else
                        if Animate_2.RunContext ~= Enum.RunContext.Client then
                            nil
                        else
                            Animate_2
            else
                if not Animate_2:IsA("LocalScript") then
                    if not Animate_2 then
                        nil
                    else
                        if not Animate_2:IsA("Script") then
                            nil
                        else
                            if Animate_2.RunContext ~= Enum.RunContext.Client then
                                nil
                            else
                                Animate_2
                else
                    Animate_2
        else
            v4 = nil
        end

        if v4 then
            local PlayEmote_2 = v4:FindFirstChild("PlayEmote")
            v3 = if not PlayEmote_2 then
                nil
            else
                if not PlayEmote_2:IsA("BindableFunction") then nil else PlayEmote_2
        else
            v3 = nil
        end

        v2 = v3 ~= nil

        if u14.Value ~= v2 then
            u14.Value = v2
            u14.ChangedEvent:Fire(v2)
        end

        u25(v2, a2)

        return
    end

    if a2 then
        local Animate_3 = a2:FindFirstChild("Animate")
        v1 = if not Animate_3 then
            if not Animate_3 then
                nil
            else
                if not Animate_3:IsA("Script") then
                    nil
                else
                    if Animate_3.RunContext ~= Enum.RunContext.Client then nil else Animate_3
        else
            if not Animate_3:IsA("LocalScript") then
                if not Animate_3 then
                    nil
                else
                    if not Animate_3:IsA("Script") then
                        nil
                    else
                        if Animate_3.RunContext ~= Enum.RunContext.Client then
                            nil
                        else
                            Animate_3
            else
                Animate_3
    else
        v1 = nil
    end

    if not v1 then
        if a2 then
            local Animate_6 = a2:FindFirstChild("Animate")
            v2 = if not Animate_6 then
                if not Animate_6 then
                    nil
                else
                    if not Animate_6:IsA("Script") then
                        nil
                    else
                        if Animate_6.RunContext ~= Enum.RunContext.Client then
                            nil
                        else
                            Animate_6
            else
                if not Animate_6:IsA("LocalScript") then
                    if not Animate_6 then
                        nil
                    else
                        if not Animate_6:IsA("Script") then
                            nil
                        else
                            if Animate_6.RunContext ~= Enum.RunContext.Client then
                                nil
                            else
                                Animate_6
                else
                    Animate_6
        else
            v2 = nil
        end

        if v2 then
            if a2 then
                local Animate_7 = a2:FindFirstChild("Animate")
                v5 = if not Animate_7 then
                    if not Animate_7 then
                        nil
                    else
                        if not Animate_7:IsA("Script") then
                            nil
                        else
                            if Animate_7.RunContext ~= Enum.RunContext.Client then
                                nil
                            else
                                Animate_7
                else
                    if not Animate_7:IsA("LocalScript") then
                        if not Animate_7 then
                            nil
                        else
                            if not Animate_7:IsA("Script") then
                                nil
                            else
                                if Animate_7.RunContext ~= Enum.RunContext.Client then
                                    nil
                                else
                                    Animate_7
                    else
                        Animate_7
            else
                v5 = nil
            end

            if v5 then
                local PlayEmote_5 = v5:FindFirstChild("PlayEmote")
                v4 = if not PlayEmote_5 then
                    nil
                else
                    if not PlayEmote_5:IsA("BindableFunction") then nil else PlayEmote_5
            else
                v4 = nil
            end

            v3 = v4 ~= nil

            if u14.Value ~= v3 then
                u14.Value = v3
                u14.ChangedEvent:Fire(v3)
            end

            u25(v3, a2)

            return
        end

        u21 = a2.ChildAdded:Connect(function(a1) -- Line: 89; upvalues: a2 (val), u14 (upval), u25 (upval)
            local v1 = a1:IsA("LocalScript")
                or a1:IsA("Script") and a1.RunContext == Enum.RunContext.Client

            if v1 and a1.Name == "Animate" then
                local v2, v3
                local v4 = a2

                if v4 then
                    local Animate = v4:FindFirstChild("Animate")
                    v3 = if not Animate then
                        if not Animate then
                            nil
                        else
                            if not Animate:IsA("Script") then
                                nil
                            else
                                if Animate.RunContext ~= Enum.RunContext.Client then
                                    nil
                                else
                                    Animate
                    else
                        if not Animate:IsA("LocalScript") then
                            if not Animate then
                                nil
                            else
                                if not Animate:IsA("Script") then
                                    nil
                                else
                                    if Animate.RunContext ~= Enum.RunContext.Client then
                                        nil
                                    else
                                        Animate
                        else
                            Animate
                else
                    v3 = nil
                end

                if v3 then
                    local PlayEmote = v3:FindFirstChild("PlayEmote")
                    v2 = if not PlayEmote then
                        nil
                    else
                        if not PlayEmote:IsA("BindableFunction") then nil else PlayEmote
                else
                    v2 = nil
                end

                local v5 = v2 ~= nil

                if u14.Value ~= v5 then
                    u14.Value = v5
                    u14.ChangedEvent:Fire(v5)
                end

                u25(v5, v4)
            end
        end)

        return
    end

    if a2 then
        local Animate_4 = a2:FindFirstChild("Animate")
        v3 = if not Animate_4 then
            if not Animate_4 then
                nil
            else
                if not Animate_4:IsA("Script") then
                    nil
                else
                    if Animate_4.RunContext ~= Enum.RunContext.Client then nil else Animate_4
        else
            if not Animate_4:IsA("LocalScript") then
                if not Animate_4 then
                    nil
                else
                    if not Animate_4:IsA("Script") then
                        nil
                    else
                        if Animate_4.RunContext ~= Enum.RunContext.Client then
                            nil
                        else
                            Animate_4
            else
                Animate_4
    else
        v3 = nil
    end

    if v3 then
        local PlayEmote_3 = v3:FindFirstChild("PlayEmote")
        v2 = if not PlayEmote_3 then
            nil
        else
            if not PlayEmote_3:IsA("BindableFunction") then nil else PlayEmote_3
    else
        v2 = nil
    end

    if not v2 then
        u22 = v1.ChildAdded:Connect(function(a1) -- Line: 105; upvalues: a2 (val), u14 (upval), u25 (upval)
            if a1:IsA("BindableFunction") and a1.Name == "PlayEmote" then
                local v1, v2
                local v3 = a2

                if v3 then
                    local Animate = v3:FindFirstChild("Animate")
                    v2 = if not Animate then
                        if not Animate then
                            nil
                        else
                            if not Animate:IsA("Script") then
                                nil
                            else
                                if Animate.RunContext ~= Enum.RunContext.Client then
                                    nil
                                else
                                    Animate
                    else
                        if not Animate:IsA("LocalScript") then
                            if not Animate then
                                nil
                            else
                                if not Animate:IsA("Script") then
                                    nil
                                else
                                    if Animate.RunContext ~= Enum.RunContext.Client then
                                        nil
                                    else
                                        Animate
                        else
                            Animate
                else
                    v2 = nil
                end

                if v2 then
                    local PlayEmote = v2:FindFirstChild("PlayEmote")
                    v1 = if not PlayEmote then
                        nil
                    else
                        if not PlayEmote:IsA("BindableFunction") then nil else PlayEmote
                else
                    v1 = nil
                end

                local v4 = v1 ~= nil

                if u14.Value ~= v4 then
                    u14.Value = v4
                    u14.ChangedEvent:Fire(v4)
                end

                u25(v4, v3)
            end
        end)
        return
    end

    if a2 then
        local Animate_5 = a2:FindFirstChild("Animate")
        v5 = if not Animate_5 then
            if not Animate_5 then
                nil
            else
                if not Animate_5:IsA("Script") then
                    nil
                else
                    if Animate_5.RunContext ~= Enum.RunContext.Client then nil else Animate_5
        else
            if not Animate_5:IsA("LocalScript") then
                if not Animate_5 then
                    nil
                else
                    if not Animate_5:IsA("Script") then
                        nil
                    else
                        if Animate_5.RunContext ~= Enum.RunContext.Client then
                            nil
                        else
                            Animate_5
            else
                Animate_5
    else
        v5 = nil
    end

    if v5 then
        local PlayEmote_4 = v5:FindFirstChild("PlayEmote")
        v4 = if not PlayEmote_4 then
            nil
        else
            if not PlayEmote_4:IsA("BindableFunction") then nil else PlayEmote_4
    else
        v4 = nil
    end

    v3 = v4 ~= nil

    if u14.Value ~= v3 then
        u14.Value = v3
        u14.ChangedEvent:Fire(v3)
    end

    u25(v3, a2)
end

local function onCharacterChanged(a1) -- Line: 146; upvalues: u21 (ref), u22 (ref), u23 (ref), u14 (val), u25 (ref)
    local v1, v2

    if u21 then
        u21:Disconnect()

        u21 = nil
    end

    if u22 then
        u22:Disconnect()

        u22 = nil
    end

    if u23 then
        u23:Disconnect()

        u23 = nil
    end

    if a1 then
        local Animate = a1:FindFirstChild("Animate")
        v2 = if not Animate then
            if not Animate then
                nil
            else
                if not Animate:IsA("Script") then
                    nil
                else
                    if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
        else
            if not Animate:IsA("LocalScript") then
                if not Animate then
                    nil
                else
                    if not Animate:IsA("Script") then
                        nil
                    else
                        if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
            else
                Animate
    else
        v2 = nil
    end

    if v2 then
        local PlayEmote = v2:FindFirstChild("PlayEmote")
        v1 = if not PlayEmote then
            nil
        else
            if not PlayEmote:IsA("BindableFunction") then nil else PlayEmote
    else
        v1 = nil
    end

    local v3 = v1 ~= nil

    if u14.Value ~= v3 then
        u14.Value = v3
        u14.ChangedEvent:Fire(v3)
    end

    u25(v3, a1)
end

;(LocalPlayer:GetPropertyChangedSignal("Character")):Connect(function()
    -- Line: 151
    -- upvalues: LocalPlayer (ref), u21 (ref), u22 (ref), u23 (ref), u14 (val), u25 (ref)
    local v1, v2
    local Character = LocalPlayer.Character

    if u21 then
        u21:Disconnect()

        u21 = nil
    end

    if u22 then
        u22:Disconnect()

        u22 = nil
    end

    if u23 then
        u23:Disconnect()

        u23 = nil
    end

    if Character then
        local Animate = Character:FindFirstChild("Animate")
        v2 = if not Animate then
            if not Animate then
                nil
            else
                if not Animate:IsA("Script") then
                    nil
                else
                    if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
        else
            if not Animate:IsA("LocalScript") then
                if not Animate then
                    nil
                else
                    if not Animate:IsA("Script") then
                        nil
                    else
                        if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
            else
                Animate
    else
        v2 = nil
    end

    if v2 then
        local PlayEmote = v2:FindFirstChild("PlayEmote")
        v1 = if not PlayEmote then
            nil
        else
            if not PlayEmote:IsA("BindableFunction") then nil else PlayEmote
    else
        v1 = nil
    end

    local v3 = v1 ~= nil

    if u14.Value ~= v3 then
        u14.Value = v3
        u14.ChangedEvent:Fire(v3)
    end

    u25(v3, Character)
end)

local Character = LocalPlayer.Character

if u21 then
    u21:Disconnect()

    u21 = nil
end

if u22 then
    u22:Disconnect()

    u22 = nil
end

if u23 then
    u23:Disconnect()

    u23 = nil
end

if Character then
    local Animate = Character:FindFirstChild("Animate")
    v2 = if not Animate then
        if not Animate then
            nil
        else
            if not Animate:IsA("Script") then
                nil
            else
                if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
    else
        if not Animate:IsA("LocalScript") then
            if not Animate then
                nil
            else
                if not Animate:IsA("Script") then
                    nil
                else
                    if Animate.RunContext ~= Enum.RunContext.Client then nil else Animate
        else
            Animate
else
    v2 = nil
end

if v2 then
    local PlayEmote = v2:FindFirstChild("PlayEmote")
    v1 = if not PlayEmote then nil else if not PlayEmote:IsA("BindableFunction") then nil else PlayEmote
else
    v1 = nil
end

local v3 = v1 ~= nil

if u14.Value ~= v3 then
    u14.Value = v3
    u14.ChangedEvent:Fire(v3)
end

u25(v3, Character)

return u14