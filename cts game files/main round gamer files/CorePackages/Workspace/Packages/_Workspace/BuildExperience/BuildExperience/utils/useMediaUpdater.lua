-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.useMediaUpdater
-- Decompile time: 9.01 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local Promise = require(Parent.Promise)
local getAssetUserAuthStore = (require(Parent.DataHydration.AssetUserAuth)).getAssetUserAuthStore
local debug = (require(Parent.DataHydration.CreatorAgentChat)).debug
local formatError = require(script.Parent.formatError)

return function(a1)
    -- Line: 34
    -- upvalues: React (val), Promise (val), debug (val), getAssetUserAuthStore (val), formatError (val)
    -- types: a1: table?
    local u6 = React.useRef(Promise.resolve())
    local onSuccess = a1

    if onSuccess then
        onSuccess = a1.onSuccess
    end

    local onError = a1

    if onError then
        onError = a1.onError
    end

    local v1 = {onSuccess, onError}
    local u23 = React.useCallback(
        function(a1, a2)
            -- Line: 39
            -- upvalues: debug (upval), u6 (val), getAssetUserAuthStore (upval), Promise (upval), onSuccess (val)
            -- upvalues: formatError (upval), onError (val)
            -- types: a1: function, a2: string
            debug.log("info", (("media_updater %* enqueued"):format(a2)))

            local v1 = (((u6.current:catch(function() -- Line: 42
                return nil
            end)):andThen(a1)):andThen(function(a1) -- Line: 46; upvalues: getAssetUserAuthStore (upval)
                return getAssetUserAuthStore().pollUntilDone(a1)
            end)):andThen(function(a1) -- Line: 49; upvalues: Promise (upval)
                if typeof(a1) == "table" and a1.status == "timed_out" then
                    return Promise.reject("Operation did not complete in time")
                end

                if a1.status == "done" then
                    return a1.operation
                end

                return a1
            end)
            u6.current = v1:catch(function() -- Line: 56
                return nil
            end)

            return (v1:andThen(function(a1) -- Line: 61; upvalues: debug (upval), a2 (val), onSuccess (upval)
                debug.log("info", (("media_updater %* succeeded"):format(a2)))

                if onSuccess then
                    onSuccess()
                end

                return a1
            end)):catch(function(a1)
                -- Line: 68
                -- upvalues: formatError (upval), debug (upval), a2 (val), onError (upval), Promise (upval)
                local v1 = formatError(a1)
                debug.log(
                    "warn",
                    ("media_updater %* failed"):format(a2),
                    {error = v1}
                )

                if onError then
                    onError(v1)
                end

                return Promise.reject(a1)
            end)
        end,
        v1
    )
    local v2 = {u23}
    local v3 = React.useCallback(
        function(a1, a2)
            -- Line: 78
            -- upvalues: u23 (val), Promise (upval), getAssetUserAuthStore (upval)
            -- types: a1: string
            return u23(
                function() -- Line: 79; upvalues: Promise (upval), a2 (val), getAssetUserAuthStore (upval), a1 (val)
                    return (Promise.resolve(a2)):andThen(function(a1_2)
                        -- Line: 80
                        -- upvalues: getAssetUserAuthStore (upval), a1 (upval)
                        -- types: a1_2: string
                        return getAssetUserAuthStore().updateIcon(a1, a1_2)
                    end)
                end,
                "setIcon"
            )
        end,
        v2
    )
    local v4 = {u23}
    v1 = React.useCallback(
        function(a1, a2)
            -- Line: 87
            -- upvalues: u23 (val), getAssetUserAuthStore (upval), Promise (upval)
            -- types: a1: string
            return u23(
                function() -- Line: 88; upvalues: getAssetUserAuthStore (upval), Promise (upval), a2 (val), a1 (val)
                    local u1 = getAssetUserAuthStore()
                    return (Promise.resolve(a2)):andThen(function(a1_2)
                        -- Line: 90
                        -- upvalues: u1 (val), a1 (upval)
                        -- types: a1_2: string
                        local v1 = a1
                        return (u1.getPreviews(v1)):andThen(function(a1_3)
                            -- Line: 91
                            -- upvalues: a1_2 (val), u1 (upval), a1 (upval)
                            -- types: a1_3: table
                            local v1 = table.clone(a1_3)
                            table.insert(
                                v1,
                                {asset = ("assets/%*"):format(a1_2)}
                            )

                            return u1.updatePreviews(a1, v1)
                        end)
                    end)
                end,
                "addPreview"
            )
        end,
        v4
    )
    local v5 = {u23}
    local v6 = {u23}

    return {
        setIcon = v3,
        addPreview = v1,
        replacePreview = React.useCallback(
            function(a1, a2, a3)
                -- Line: 103
                -- upvalues: u23 (val), getAssetUserAuthStore (upval), Promise (upval)
                -- types: a1: string, a3: string
                return u23(
                    function()
                        -- Line: 104
                        -- upvalues: getAssetUserAuthStore (upval), Promise (upval), a2 (val), a1 (val), a3 (val)
                        local u1 = getAssetUserAuthStore()
                        return (Promise.resolve(a2)):andThen(function(a1_2)
                            -- Line: 106
                            -- upvalues: u1 (val), a1 (upval), a3 (upval), Promise (upval)
                            -- types: a1_2: string
                            local v1 = a1
                            return (u1.getPreviews(v1)):andThen(function(a1_3)
                                -- Line: 107
                                -- upvalues: a3 (upval), Promise (upval), a1_2 (val), u1 (upval), a1 (upval)
                                -- types: a1_3: table
                                local v1 = nil

                                for i, j in a1_3 do
                                    if j.asset == a3 then
                                        v1 = i
                                        break
                                    end
                                end

                                if v1 == nil then
                                    return Promise.reject((("Preview \"%*\" not found"):format(a3)))
                                end

                                local v2 = table.clone(a1_3)
                                local v3 = table.clone(a1_3[v1])
                                v3.asset = ("assets/%*"):format(a1_2)
                                v2[v1] = v3

                                return u1.updatePreviews(a1, v2)
                            end)
                        end)
                    end,
                    "replacePreview"
                )
            end,
            v5
        ),
        removePreview = React.useCallback(
            function(a1, a2)
                -- Line: 130
                -- upvalues: u23 (val), getAssetUserAuthStore (upval), Promise (upval)
                -- types: a1: string, a2: string
                return u23(
                    function()
                        -- Line: 131
                        -- upvalues: getAssetUserAuthStore (upval), a1 (val), a2 (val), Promise (upval)
                        local u1 = getAssetUserAuthStore()
                        return (u1.getPreviews(a1)):andThen(function(a1_2)
                            -- Line: 133
                            -- upvalues: a2 (upval), Promise (upval), u1 (val), a1 (upval)
                            -- types: a1_2: table
                            local v1 = nil

                            for i, j in a1_2 do
                                if j.asset == a2 then
                                    v1 = i
                                    break
                                end
                            end

                            if v1 == nil then
                                return Promise.reject((("Preview \"%*\" not found"):format(a2)))
                            end

                            local v2 = table.clone(a1_2)
                            table.remove(v2, v1)

                            return u1.updatePreviews(a1, v2)
                        end)
                    end,
                    "removePreview"
                )
            end,
            v6
        ),
    }
end