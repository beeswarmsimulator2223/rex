-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SplashScreenManager.SplashScreenManager.SplashScreenManager
-- Decompile time: 13.46 ms

local Parent = (script:FindFirstAncestor("SplashScreenManager")).Parent
game:GetService("RunService")

local RunService = require(Parent.MockableProxyServices).RunService
local u15 = nil

local function obfuscateEnvironment() -- Line: 19; upvalues: u15 (ref)
    u15 = Instance.new("ColorCorrectionEffect")

    if u15 then
        u15.Name = "__SplashScreenManager_Fader__"
        u15.Parent = game:GetService("Lighting")
        u15.TintColor = Color3.new(0, 0, 0)
        u15.Enabled = true
    end
end

local function unobfuscateEnvironment() -- Line: 30; upvalues: u15 (ref)
    if u15 then
        u15:Destroy()

        u15 = nil
    end
end

local u18 = false
local u19 = true
local u20 = false
local u21 = {}

local function callCallbacks() -- Line: 43; upvalues: u21 (val), u19 (ref)
    for i, j in u21 do
        j(u19)
    end
end

return {
    initialize = function(a1, a2, a3)
        -- Line: 50
        -- upvalues: u20 (ref), u18 (ref), u19 (ref), u15 (ref), u21 (val), RunService (ref)
        -- types: a1: number, a2: number?, a3: number?
        if not u20 and not u18 then
            u19 = false
            u15 = Instance.new("ColorCorrectionEffect")

            if u15 then
                u15.Name = "__SplashScreenManager_Fader__"
                u15.Parent = game:GetService("Lighting")
                u15.TintColor = Color3.new(0, 0, 0)
                u15.Enabled = true
            end

            for i, j in u21 do
                j(u19)
            end

            local u36 = {}
            local u37 = 0
            local u39 = 1 / a1
            local u41 = a3 or a1
            local u43 = tick()
            local u44 = 0
            local u45 = nil

            local function v1() -- Line: 65; upvalues: u45 (ref), u15 (upval), u19 (upval), u20 (upval)
                if u45 then
                    u45:Disconnect()
                end

                if u15 then
                    u15:Destroy()

                    u15 = nil
                end

                u19 = true
                u20 = false
            end

            u45 = (RunService.RenderStepped:Connect(function(a1)
                -- Line: 74
                -- upvalues: u44 (ref), u43 (val), u36 (val), u37 (ref), u41 (val), a2 (val), u39 (val), u19 (upval)
                -- upvalues: u21 (upval), u45 (ref), u15 (upval), u20 (upval)
                u44 = tick() - u43
                table.insert(u36, a1)

                u37 = u37 + a1
                local v1 = #u36

                if u41 < v1 then
                    v1 = table.remove(u36, 1)

                    if v1 ~= nil then
                        u37 = u37 - v1
                    end
                end

                v1 = u37 / #u36

                if not a2 then
                    if u41 <= #u36 and (math.floor(v1 * 100)) <= math.floor(u39 * 100) then
                        u19 = true

                        for i, j in u21 do
                            j(u19)
                        end

                        if u45 then
                            u45:Disconnect()
                        end

                        if u15 then
                            u15:Destroy()

                            u15 = nil
                        end

                        u19 = true
                        u20 = false
                    end
                elseif a2 < u44 then
                    u19 = true

                    for k, n in u21 do
                        n(u19)
                    end

                    if u45 then
                        u45:Disconnect()
                    end

                    if u15 then
                        u15:Destroy()

                        u15 = nil
                    end

                    u19 = true
                    u20 = false
                elseif u41 <= #u36 and (math.floor(v1 * 100)) <= math.floor(u39 * 100) then
                    u19 = true

                    for m, i5 in u21 do
                        i5(u19)
                    end

                    if u45 then
                        u45:Disconnect()
                    end

                    if u15 then
                        u15:Destroy()

                        u15 = nil
                    end

                    u19 = true
                    u20 = false
                end
            end))
            u20 = true
        end
    end,
    addStatusChangeListener = function(a1) -- Line: 106; upvalues: u21 (val)
        table.insert(u21, a1)
        return a1
    end,
    removeStatusChangeListener = function(a1) -- Line: 111; upvalues: u21 (val)
        for i, j in u21 do
            if j == a1 then
                table.remove(u21, i)
            end
        end
    end,
    isFPSAtTarget = function() -- Line: 119; upvalues: u19 (ref)
        return u19
    end,
    __setTestMode = function() -- Line: 123; upvalues: u18 (ref)
        u18 = true
    end,
}