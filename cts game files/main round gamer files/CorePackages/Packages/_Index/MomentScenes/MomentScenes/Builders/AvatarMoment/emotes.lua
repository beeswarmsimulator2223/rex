-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders.AvatarMoment.emotes
-- Decompile time: 1.49 ms

local u23 = table.freeze({
    wave = table.freeze({r6 = 128777973, r15 = 507770239}),
    point = table.freeze({r6 = 128853357, r15 = 507770453}),
    dance = table.freeze({r6 = 182435998, r15 = 507771019}),
    dance2 = table.freeze({r6 = 182436842, r15 = 507776043}),
    dance3 = table.freeze({r6 = 182436935, r15 = 507777268}),
    laugh = table.freeze({r6 = 129423131, r15 = 507770818}),
    cheer = table.freeze({r6 = 129423030, r15 = 507770677}),
})
local u24 = {}

for i in u23 do
    u24[i] = true
end

table.freeze(u24)

return {
    resolve = function(a1, a2) -- Line: 65; upvalues: u23 (val); types: a1: string
        local v1 = u23[a1]

        if a2 == Enum.HumanoidRigType.R6 then
            return v1.r6
        end

        return v1.r15
    end,
    isName = function(a1) -- Line: 77; upvalues: u24 (val)
        local v1 = false

        if typeof(a1) == "string" then
            v1 = u24[a1] == true
        end

        return v1
    end,
}