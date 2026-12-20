-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarPreview.createAvatarModelPool
-- Decompile time: 8.72 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local AvatarViewport = require(Parent.AvatarViewport)
local AvatarModelBuilder = require(script.Parent.AvatarModelBuilder)

require(AvatarWorkshop.Stores.AvatarStateTypes)

local AvatarPreviewUtils = require(script.Parent.AvatarPreviewUtils)
local runAndWaitForClusterComposition = require(script.Parent.runAndWaitForClusterComposition)

local function finishModelSetup(a1) -- Line: 21; upvalues: AvatarViewport (val); types: a1: userdata
    local humanoid = AvatarViewport.ModelSources.finishModelSetup(a1).humanoid

    if humanoid then
        humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    end
end

return function(a1)
    -- Line: 31
    -- upvalues: AvatarModelBuilder (val), AvatarViewport (val), AvatarPreviewUtils (val)
    -- upvalues: runAndWaitForClusterComposition (val)
    local u2 = a1

    if not u2 then
        u2 = AvatarModelBuilder
    end

    local u3 = {}
    local u4 = {}
    local u5 = false

    local function acquireModel(a1, a2)
        -- Line: 39
        -- upvalues: u3 (val), u2 (val), u5 (ref), AvatarViewport (upval)
        -- types: a1: userdata
        local v1 = u3[a2]

        if v1 then
            return v1, true
        end

        local v2 = u2.createModel(a1, a2)

        if u5 then
            v2:Destroy()
            return nil, false
        end

        local v3 = u3[a2]

        if v3 then
            v2:Destroy()
            return v3, true
        end

        local humanoid = AvatarViewport.ModelSources.finishModelSetup(v2).humanoid

        if humanoid then
            humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        end

        u3[a2] = v2

        return v2, false
    end

    return {
        build = function(a1, a2, a3)
            -- Line: 63
            -- upvalues: u2 (val), u5 (ref), u3 (val), AvatarViewport (upval), AvatarPreviewUtils (upval), u4 (val)
            -- upvalues: runAndWaitForClusterComposition (upval)
            -- types: a2: userdata, a3: function?
            local u42, u43, v1
            local u6 = u2.applyDefaultClothing(a1.humanoidDescription)

            if u5 then
                return nil
            end

            local rigType = a1.rigType
            local v2 = u3[rigType]

            if not v2 then
                v1 = u2.createModel(u6, rigType)

                if not u5 then
                    local v3 = u3[rigType]

                    if not v3 then
                        local humanoid = AvatarViewport.ModelSources.finishModelSetup(v1).humanoid

                        if humanoid then
                            humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                        end

                        u3[rigType] = v1
                        u42 = v1
                        u43 = false
                    else
                        v1:Destroy()

                        u42 = v3
                        u43 = true
                    end
                else
                    v1:Destroy()

                    u42 = nil
                    u43 = false
                end
            else
                u42 = v2
                u43 = true
            end

            if not u42 then
                return nil
            end

            v2 = {}

            for i, j in u3 do
                if i ~= rigType and j.Parent ~= nil then
                    j.Parent = nil
                    table.insert(v2, j)
                end
            end

            v1 = u42.Parent == a2
            local Humanoid = u42:FindFirstChildOfClass("Humanoid")

            local function present()
                -- Line: 87
                -- upvalues: u42 (val), a2 (val), u43 (val), Humanoid (val), u2 (upval), u6 (val)
                u42.Parent = a2

                if u43 and Humanoid then
                    u2.applyDescription(Humanoid, u6)
                end
            end

            local u73 = {humanoidDescription = u6, rigType = rigType, gearId = a1.gearId}
            local success, err = pcall(function()
                -- Line: 101
                -- upvalues: Humanoid (val), AvatarPreviewUtils (upval), u73 (val), u4 (upval), rigType (val), a3 (val)
                -- upvalues: runAndWaitForClusterComposition (upval), present (val), u42 (val), a2 (val), u43 (val)
                -- upvalues: u2 (upval), u6 (val)
                if Humanoid and AvatarPreviewUtils.needsClusterComposition(u73, u4[rigType]) then
                    if a3 then
                        a3()
                    end

                    runAndWaitForClusterComposition(
                        Humanoid.ClusterCompositionFinished,
                        present,
                        nil,
                        function() -- Line: 106; upvalues: u42 (upval)
                            return u42:FindFirstChildWhichIsA("WrapLayer", true) ~= nil
                        end
                    )

                    return
                end

                u42.Parent = a2

                if u43 and Humanoid then
                    u2.applyDescription(Humanoid, u6)
                end
            end)

            if not success then
                if not v1 and not u5 then
                    u42.Parent = nil

                    for k, n in v2 do
                        n.Parent = a2
                    end
                end

                error(err, 0)
            end

            u4[rigType] = u6

            if u5 then
                return nil
            end

            return u42
        end,
        destroy = function() -- Line: 132; upvalues: u5 (ref), u3 (val), u4 (val)
            u5 = true

            for i, j in u3 do
                j:Destroy()
            end

            table.clear(u3)
            table.clear(u4)
        end,
    }
end