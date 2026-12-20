-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.Hooks.useViewportModelLoader
-- Decompile time: 4.18 ms

local AvatarViewport = script:FindFirstAncestor("AvatarViewport")
local Parent = AvatarViewport.Parent
local React = require(Parent.React)

require(AvatarViewport.Types)

local function destroyLoadedModel(a1) -- Line: 25; types: a1: table
    local current = a1.current

    if current then
        current:Destroy()

        a1.current = nil
    end
end

return function(a1) -- Line: 33; upvalues: React (val); types: a1: table
    local v1, u5 = React.useState(true)
    local v2, u10 = React.useState(false)
    local v3, u15 = React.useState(nil)
    local u19 = React.useRef(0)
    local u23 = React.useRef(nil)
    local u27 = React.useRef(a1.onModelReady)
    local u31 = React.useRef(a1.onLoadFailed)
    u27.current = a1.onModelReady
    u31.current = a1.onLoadFailed
    local useCallback = React.useCallback
    local v4 = {a1.modelSource, a1.worldModelRef}
    local u40 = useCallback(
        function(a1_2)
            -- Line: 45
            -- upvalues: a1 (val), u19 (val), u5 (val), u10 (val), u15 (val), u23 (val), u31 (val), u27 (val)
            -- types: a1_2: boolean
            local modelSource = a1.modelSource
            local v1 = u19
            v1.current = v1.current + 1
            local current = u19.current

            if a1_2 then
                u5(true)
            end

            u10(false)
            u15(nil)

            local v2 = u23
            local current_2 = v2.current

            if current_2 then
                current_2:Destroy()

                v2.current = nil
            end

            task.spawn(function()
                -- Line: 57
                -- upvalues: u19 (upval), current (val), modelSource (val), a1_2 (val), u5 (upval), u31 (upval)
                -- upvalues: a1 (upval), u23 (upval), u15 (upval), u10 (upval), u27 (upval)
                local v1 = modelSource({
                    isCancelled = function() -- Line: 58; upvalues: u19 (upval), current (upval)
                        return u19.current ~= current
                    end,
                })

                if u19.current ~= current then
                    if v1 and v1.model then
                        v1.model:Destroy()
                    end

                    return
                end

                if not v1 then
                    if a1_2 then
                        u5(false)
                    end

                    if u31.current then
                        u31.current()
                    end

                    return
                end

                local current_2 = a1.worldModelRef.current

                if not current_2 then
                    v1.model:Destroy()

                    if a1_2 then
                        u5(false)
                    end

                    return
                end

                v1.model.Parent = current_2
                u23.current = v1.model

                u15(v1.model)
                u10(true)

                if a1_2 then
                    u5(false)
                end

                if u27.current then
                    u27.current(v1)
                end
            end)
        end,
        v4
    )
    local v5 = {u40}

    React.useLayoutEffect(
        function() -- Line: 104; upvalues: u40 (val), u19 (val), u10 (val), u15 (val), u23 (val)
            u40(true)
            return function() -- Line: 106; upvalues: u19 (upval), u10 (upval), u15 (upval), u23 (upval)
                local v1 = u19
                v1.current = v1.current + 1

                u10(false)
                u15(nil)

                v1 = u23
                local current = v1.current

                if current then
                    current:Destroy()

                    v1.current = nil
                end
            end
        end,
        v5
    )

    return {isLoading = v1, isReady = v2, model = v3}
end