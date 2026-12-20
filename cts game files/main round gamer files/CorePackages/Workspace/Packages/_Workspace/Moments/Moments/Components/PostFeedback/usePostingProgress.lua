-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.usePostingProgress
-- Decompile time: 4.46 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local RunService = game:GetService("RunService")
local React = require(Parent.React)
local estimatePostingProgress = require(Moments.Components.PostFeedback.estimatePostingProgress)

game:DefineFastInt("MomentsPostingProgressSeconds", 100)
game:DefineFastInt("MomentsPostingProgressTargetPercent", 90)

local function getPercent(a1) -- Line: 20; upvalues: estimatePostingProgress (val); types: a1: number?
    if a1 == nil then
        return 0
    end

    local FastInt = game:GetFastInt("MomentsPostingProgressSeconds")
    local v1 = (game:GetFastInt("MomentsPostingProgressTargetPercent")) / 100

    return estimatePostingProgress(os.clock(), a1, FastInt, v1) * 100
end

return function(a1)
    -- Line: 29
    -- upvalues: React (val), estimatePostingProgress (val), RunService (val)
    -- types: a1: number?
    local v1
    local useBinding = React.useBinding

    if a1 ~= nil then
        local FastInt = game:GetFastInt("MomentsPostingProgressSeconds")
        local v2 = game:GetFastInt("MomentsPostingProgressTargetPercent") / 100
        v1 = estimatePostingProgress(os.clock(), a1, FastInt, v2) * 100
    else
        v1 = 0
    end

    local v3, u26 = useBinding(v1)
    local v4 = {a1}

    React.useEffect(
        function() -- Line: 32; upvalues: a1 (val), u26 (val), estimatePostingProgress (upval), RunService (upval)
            local v1

            if a1 == nil then
                return nil
            end

            local v2 = u26
            local v3 = a1

            if v3 ~= nil then
                local FastInt = game:GetFastInt("MomentsPostingProgressSeconds")
                local v4 = game:GetFastInt("MomentsPostingProgressTargetPercent") / 100
                v1 = estimatePostingProgress(os.clock(), v3, FastInt, v4) * 100
            else
                v1 = 0
            end

            v2(v1)

            local u32 = RunService.Heartbeat:Connect(function()
                -- Line: 37
                -- upvalues: u26 (upval), a1 (upval), estimatePostingProgress (upval)
                local v1
                local v2 = u26
                local v3 = a1

                if v3 ~= nil then
                    local FastInt = game:GetFastInt("MomentsPostingProgressSeconds")
                    local v4 = game:GetFastInt("MomentsPostingProgressTargetPercent") / 100
                    v1 = estimatePostingProgress(os.clock(), v3, FastInt, v4) * 100
                else
                    v1 = 0
                end

                v2(v1)
            end)

            return function() -- Line: 40; upvalues: u32 (val)
                u32:Disconnect()
            end
        end,
        v4
    )

    if a1 ~= nil then
        return v3
    end

    return nil
end