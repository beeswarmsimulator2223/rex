-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.createDefaultVoiceDeviceRequester
-- Decompile time: 2.35 ms

return function(a1) -- Line: 15; types: a1: table
    local u1 = {}
    local u2 = {}

    local function tryCreateDevice(a1_2) -- Line: 19; upvalues: a1 (val); types: a1_2: userdata
        local success, err = pcall(a1.isVoiceEnabledAsync, a1_2)

        if not success then
            a1.log("Error getting voice enabled status for", a1_2.Name, ": \"", err, "\"")
            return
        end

        a1.log("Voice enabled for", a1_2.Name, ":", err)

        if err and a1.isPlayerInGame(a1_2) then
            xpcall(
                a1.createDevice,
                function(a1_3) -- Line: 27; upvalues: a1 (upval), a1_2 (val)
                    a1.log("Error creating voice device for", a1_2.Name, ": \"", a1_3, "\"")
                end,
                a1_2
            )
        end
    end

    return function(a1_2)
        -- Line: 33
        -- upvalues: u1 (val), u2 (val), a1 (val), tryCreateDevice (val)
        -- types: a1_2: userdata
        if u1[a1_2] then
            u2[a1_2] = true
            return
        end

        if a1.playerHasDevice(a1_2) then
            a1.log("Skipping voice device for", a1_2.Name, "that already has one")
            return
        end

        u1[a1_2] = true

        repeat
            u2[a1_2] = nil
            tryCreateDevice(a1_2)
        until not u2[a1_2] or a1.playerHasDevice(a1_2) or not a1.isPlayerInGame(a1_2)

        u1[a1_2] = nil
        u2[a1_2] = nil
    end
end