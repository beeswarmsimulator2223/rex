-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Hooks.useCaptureUploads
-- Decompile time: 9.90 ms

local CoreScriptsPlayerFeedback = script:FindFirstAncestor("CoreScriptsPlayerFeedback")
local Parent = CoreScriptsPlayerFeedback.Parent
local React = require(Parent.React)

require(CoreScriptsPlayerFeedback.CaptureTypes)

local getCaptureKey = require(CoreScriptsPlayerFeedback.Utils.getCaptureKey)
local uploadCaptureAsset = require(CoreScriptsPlayerFeedback.Utils.uploadCaptureAsset)

return function() -- Line: 25; upvalues: React (val), getCaptureKey (val), uploadCaptureAsset (val)
    local u3, u4 = React.useState({})
    local u8 = React.useRef({})
    local u12 = React.useRef({})
    local u16 = React.useRef(0)
    local v1 = {u3}
    local v2 = React.useMemo(
        function() -- Line: 34; upvalues: u3 (val)
            for i, j in u3 do
                if j.status == "uploading" then
                    return true
                end
            end

            return false
        end,
        v1
    )
    local v3 = {u3}
    local v4 = {u3}

    return {
        uploadStatuses = u3,
        anyUploading = v2,
        hasNonModerationFailure = React.useMemo(
            function() -- Line: 43; upvalues: u3 (val)
                for i, j in u3 do
                    if j.status == "failed"
                        and j.failureReason ~= Enum.UploadCaptureResult.CaptureModerated then
                        return true
                    end
                end

                return false
            end,
            v3
        ),
        onCapturesAdded = React.useCallback(
            function(a1)
                -- Line: 54
                -- upvalues: getCaptureKey (upval), u3 (val), u4 (val), u8 (val), u12 (val), u16 (val)
                -- upvalues: uploadCaptureAsset (upval)
                -- types: a1: table
                local u1 = {}

                for i, j in a1 do
                    u1[getCaptureKey(j)] = j
                end

                local u12_2 = {}

                for k, n in u1 do
                    if u3[k] == nil then
                        table.insert(u12_2, n)
                    end
                end

                u4(function(a1) -- Line: 68; upvalues: u1 (val), u12_2 (val), getCaptureKey (upval), u8 (upval)
                    local v1, v2
                    local v3 = {}

                    for i, j in a1 do
                        if u1[i] then
                            v3[i] = j
                        end
                    end

                    local order = 0

                    for k, n in a1 do
                        if n.order and order < n.order then
                            order = n.order
                        end
                    end

                    for m, i5 in u12_2 do
                        order = order + 1
                        v1 = getCaptureKey(i5)
                        v2 = u8.current[v1]

                        if not v2 then
                            v3[v1] = {status = "uploading", capture = i5, order = order}
                        else
                            v3[v1] = {
                                capture = i5,
                                status = v2.status,
                                assetId = v2.assetId,
                                failureReason = v2.failureReason,
                                order = order,
                            }
                        end
                    end

                    return v3
                end)

                for m, i5 in u12_2 do
                    local u41 = getCaptureKey(i5)

                    if not u8.current[u41] and not u12.current[u41] then
                        u16.current = u16.current + 1
                        local current = u16.current
                        u12.current[u41] = current

                        task.spawn(function()
                            -- Line: 108
                            -- upvalues: uploadCaptureAsset (upval), i5 (val), u12 (upval), u41 (val), current (val)
                            -- upvalues: u8 (upval), u4 (upval)
                            local v1, v2 = uploadCaptureAsset(i5)

                            if u12.current[u41] ~= current then
                                return
                            end

                            u12.current[u41] = nil
                            local u13 = {capture = i5}
                            u13.status = if v1 == nil then "failed" else "succeeded"
                            u13.failureReason = v2
                            u13.assetId = v1
                            local v3 = true

                            if v1 == nil then
                                v3 = v2 == Enum.UploadCaptureResult.CaptureModerated
                            end

                            if v3 then
                                u8.current[u41] = u13
                            end

                            u4(function(a1) -- Line: 125; upvalues: u41 (upval), i5 (upval), u13 (val)
                                if not a1[u41] then
                                    return a1
                                end

                                local v1 = table.clone(a1)
                                local v2 = u41
                                local v3 = {
                                    capture = i5,
                                    status = u13.status,
                                    failureReason = u13.failureReason,
                                    assetId = u13.assetId,
                                }
                                local order = a1[u41] and a1[u41].order
                                v3.order = order
                                v1[v2] = v3

                                return v1
                            end)
                        end)
                    end
                end
            end,
            v4
        ),
        onCaptureRemoved = React.useCallback(
            function(a1) -- Line: 143; upvalues: u4 (val); types: a1: string
                u4(function(a1_2) -- Line: 144; upvalues: a1 (val)
                    local v1 = table.clone(a1_2)
                    v1[a1] = nil

                    return v1
                end)
            end,
            {}
        ),
    }
end