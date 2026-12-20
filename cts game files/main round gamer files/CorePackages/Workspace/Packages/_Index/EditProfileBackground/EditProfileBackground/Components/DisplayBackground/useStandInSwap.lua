-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Components.DisplayBackground.useStandInSwap
-- Decompile time: 3.67 ms

local Parent = (script:FindFirstAncestor("EditProfileBackground")).Parent
local React = require(Parent.React)
local RunService = game:GetService("RunService")

local function withVisibility(a1) -- Line: 25; types: a1: table
    return 1 - (1 - a1[1]) * a1[2]
end

local function approach(a1, a2, a3, a4) -- Line: 29; types: a1: number, a2: number, a3: number, a4: number
    if a1 < a2 then
        return (math.min(a2, a1 + a4 / a3))
    end

    return (math.max(a2, a1 - a4 / a3))
end

return function(a1) -- Line: 36; upvalues: React (val), RunService (val), withVisibility (val); types: a1: table
    local userId = a1.userId
    local v1, u9 = React.useBinding(if not userId then 1 else 0)
    local v2, u14 = React.useBinding(0)
    local u18 = React.useRef(nil)
    local u22 = React.useRef(nil)
    local v3 = {userId}

    React.useEffect(
        function()
            -- Line: 44
            -- upvalues: userId (val), u9 (val), a1 (val), RunService (upval), u18 (val), u22 (val), u14 (val)
            if userId == nil then
                u9(1)
                return nil
            end

            local u5 = 0
            local u6 = 0
            local u7 = 0
            local u8 = nil
            local runService = a1.runService or RunService
            u8 = runService.RenderStepped:Connect(function(a1_2)
                -- Line: 51
                -- upvalues: u7 (ref), u18 (upval), userId (upval), u22 (upval), u5 (ref), a1 (upval), u6 (ref)
                -- upvalues: u9 (upval), u14 (upval), u8 (ref)
                -- types: a1_2: number
                local v1
                u7 = u7 + a1_2
                local v2 = u18.current == userId
                local v3 = u22.current == userId
                local v4 = if v2 then 0 else if v3 then 1 else if not (u7 >= 0.6) then 0 else 1
                local v5 = if not v2 then 0 else if not (u5 <= 0) then 0 else 1

                if a1.isReducedMotion then
                    u5 = v4
                    u6 = if not v2 then 0 else 1
                elseif not ((a1.transparency:getValue()) >= 1) then
                    local v6 = u5
                    local v7 = if not (u5 < v4) then 0.1 else 0.15
                    u5 = if not (v6 < v4) then
                        math.max(v4, v6 - a1_2 / v7)
                    else
                        math.min(v4, v6 + a1_2 / v7)
                    v6 = u6
                    u6 = if not (v6 < v5) then
                        math.max(v5, v6 - a1_2 / 0.15)
                    else
                        math.min(v5, v6 + a1_2 / 0.15)
                else
                    u5 = v4
                    u6 = if not v2 then 0 else 1
                end

                u9(u5)
                u14(u6)

                if not v2 then
                    v1 = v3 and u5 >= 1
                else
                    v1 = false

                    if u5 <= 0 then
                        v1 = u6 >= 1
                    end
                end

                if v1 and u8 then
                    u8:Disconnect()
                end
            end)

            return function() -- Line: 76; upvalues: u8 (ref), u18 (upval), u22 (upval)
                if u8 then
                    u8:Disconnect()
                end

                u18.current = nil
                u22.current = nil
            end
        end,
        v3
    )

    return {
        genericTransparency = React.joinBindings({a1.transparency, v1}):map(withVisibility),
        bodyShapeTransparency = React.joinBindings({a1.transparency, v2}):map(withVisibility),
        onBodyShapePlaced = function() -- Line: 88; upvalues: u18 (val), userId (val)
            u18.current = userId
        end,
        onBodyShapeMissing = function() -- Line: 91; upvalues: u22 (val), userId (val)
            u22.current = userId
        end,
    }
end