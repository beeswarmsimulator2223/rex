-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.RecordedScreenContext
-- Decompile time: 1.95 ms

return {
    start = function(a1) -- Line: 14
        local u1 = nil
        local u2 = nil
        local success, err = pcall(function() -- Line: 17; upvalues: a1 (val), u2 (ref), u1 (ref)
            local ExperienceStateRecordingService = a1 or game:GetService("ExperienceStateRecordingService")

            if ExperienceStateRecordingService == nil then
                return
            end

            u2 = ExperienceStateRecordingService.ScreenContextReplaying:Connect(function(a1, a2, a3, a4, a5, a6, a7)
                -- Line: 25
                -- upvalues: u1 (upval)
                -- types: a1: Vector2, a2: userdata, a3: userdata, a4: userdata, a5: userdata, a6: Vector2, a7: number
                if typeof(a1) == "Rect" and typeof(a2) == "Vector2" and typeof(a3) == "Vector2" then
                    local v1 = Vector2.new(a1.Width, a1.Height) - a2 - a3
                    u1 = if not (16 <= v1.X) then nil else if not (16 <= v1.Y) then nil else v1
                end
            end)
        end)

        if not success then
            warn("[AIMALIGN] recorded screen context event unavailable: " .. tostring(err))
        end

        return {
            getViewportSize = function() -- Line: 59; upvalues: u1 (ref)
                return u1
            end,
            reset = function() -- Line: 64; upvalues: u1 (ref)
                u1 = nil
            end,
            stop = function() -- Line: 68; upvalues: u2 (ref), u1 (ref)
                if u2 ~= nil then
                    u2:Disconnect()

                    u2 = nil
                end

                u1 = nil
            end,
        }
    end,
}