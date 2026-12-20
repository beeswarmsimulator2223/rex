-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.PartyInviteNudge
-- Decompile time: 1.53 ms

local u0 = {
    Windows = true,
    iOS = true,
    Android = true,
    OSX = true,
    Win32 = true,
    Windows_Universal = true,
}
return {
    isOnPartySupportedDevice = function(a1) -- Line: 14; upvalues: u0 (val); types: a1: userdata
        local v1 = false

        if a1.VRDevice == "" then
            v1 = false

            if typeof(a1.OsPlatform) == "string" then
                v1 = u0[a1.OsPlatform] == true
            end
        end

        return v1
    end,
    tryCreate = function(a1, a2, a3) -- Line: 21; upvalues: u0 (val); types: a1: userdata?, a2: userdata, a3: function
        if not a1 then
            return false
        end

        if a1.PartyId ~= "" and a2.PartyId == "" then
            local v1 = false

            if a1.VRDevice == "" then
                v1 = false

                if typeof(a1.OsPlatform) == "string" then
                    v1 = u0[a1.OsPlatform] == true
                end
            end

            if v1 then
                v1 = false

                if a2.VRDevice == "" then
                    v1 = false

                    if typeof(a2.OsPlatform) == "string" then
                        v1 = u0[a2.OsPlatform] == true
                    end
                end

                if v1 then
                    local v2
                    v1, v2 = a3(a1.UserId, a2.UserId, "PartyInviteNudgeInExperience")
                    local v3 = v1

                    if v3 then
                        v3 = false

                        if typeof(v2) == "table" then
                            v3 = v2.nudge ~= nil
                        end
                    end

                    return v3
                end
            end

            return false
        end

        return false
    end,
}