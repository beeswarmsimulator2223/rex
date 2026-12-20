-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MediaSelectionPage.MediaSelector
-- Decompile time: 59.79 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local AppComposition = require(Parent.AppComposition)
local Promise = require(Parent.Promise)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local useCompositionLayout = AppComposition.useCompositionLayout
local ScrollView = Foundation.ScrollView
local View = Foundation.View
local SignalsReact = require(Parent.SignalsReact)
local getGameMediaStore = require(Parent.DataHydration).Game.getGameMediaStore
local UniverseConfiguration = require(Parent.DataHydration.UniverseConfiguration)
local createGalleryCaptureSource = require(Parent.Moments.createGalleryCaptureSource)
local useTokens = Foundation.Hooks.useTokens
local getGameMediaForUniverse = require(BuildExperience.utils.getGameMediaForUniverse)
local useMediaUpdater = require(BuildExperience.utils.useMediaUpdater)
local uploadCaptureAsync = require(BuildExperience.utils.uploadCaptureAsync)
local getThumbnailUrlAsync = require(BuildExperience.utils.getThumbnailUrlAsync)
local createImageAssetAsync = require(BuildExperience.utils.createImageAssetAsync)
local CaptureSelectionView = require(script.Parent.CaptureSelectionView)
local FilmstripSlot = require(script.Parent.FilmstripSlot)
local MediaPreview = require(script.Parent.MediaPreview)

require(script.Parent.types)

local FFlagMediaSelectorErrorLogging = require(BuildExperience.Flags.FFlagMediaSelectorErrorLogging)
local formatError = require(BuildExperience.utils.formatError)
local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED

return function(a1)
    -- Line: 55
    -- upvalues: useCompositionLayout (val), useLocalization (val), LocalizationStrings (val)
    -- upvalues: FFlagMediaSelectorErrorLogging (val), getGameMediaForUniverse (val), React (val)
    -- upvalues: UniverseConfiguration (val), SignalsReact (val), useTokens (val), createGalleryCaptureSource (val)
    -- upvalues: useMediaUpdater (val), getGameMediaStore (val), formatError (val), uploadCaptureAsync (val)
    -- upvalues: getThumbnailUrlAsync (val), Promise (val), createImageAssetAsync (val), CaptureSelectionView (val)
    -- upvalues: FilmstripSlot (val), View (val), Snackbar_DEPRECATED (val), MediaPreview (val), ScrollView (val)
    -- upvalues: Foundation (val)
    -- types: a1: table
    local createElement_10, v1, v2, v3
    local v4 = useCompositionLayout()
    local v5 = useLocalization({
        captureLibrary = LocalizationStrings.MEDIA_SELECTION_CAPTURE_LIBRARY,
        delete = LocalizationStrings.MEDIA_SELECTION_DELETE,
    })
    local u14 = if not FFlagMediaSelectorErrorLogging then
        nil
    else
        useLocalization({mediaError = "Feature.Moments.Label.Error"})
    local captureLibrary = v5.captureLibrary
    local delete = v5.delete
    local u21 = getGameMediaForUniverse(a1.universeId)
    local useMemo = React.useMemo
    local v6 = {a1.universeId}
    local u31 = SignalsReact.useSignalState(
        (useMemo(
            function() -- Line: 69; upvalues: UniverseConfiguration (upval), a1 (val)
                return UniverseConfiguration.getUniverseConfigurationStore().getAndFetchSummary(a1.universeId)
            end,
            v6
        )).data
    )
    local u35 = if not u31 then nil else tostring(u31.rootPlaceId)
    local v7 = useTokens()
    local v8, u43 = React.useState(u21.icon)
    local u47, u48 = React.useState(u21.thumbnails)
    local u821, u53 = React.useState({kind = "icon"})
    local v9, u58 = React.useState(false)
    local u837, u63 = React.useState(nil)
    local editor, editor_2 = React.useState("editor")
    local u72, u73 = React.useState(nil)
    local u842, u78 = React.useState({})
    local v10, u83 = React.useState("")
    local u87 = React.useRef(0)
    local u91 = React.useRef(false)
    local u97 = React.useRef(#u21.thumbnails + 1)
    local v11 = React.useRef(nil)

    if v11.current == nil then
        v11.current = createGalleryCaptureSource(
            nil,
            nil,
            {Enum.CaptureType.Screenshot}
        )
    end

    local u113 = React.useRef(u47)
    u113.current = u47
    React.useRef(v8).current = v8
    local u120 = useMediaUpdater()
    local useEffect = React.useEffect
    local v12 = {u21.thumbnails}

    useEffect(
        function() -- Line: 101; upvalues: u87 (val), u48 (val), u21 (val)
            if u87.current ~= 0 then
                return
            end

            u48(u21.thumbnails)
        end,
        v12
    )

    local useEffect_2 = React.useEffect
    v12 = {u21.icon}

    useEffect_2(
        function() -- Line: 112; upvalues: u87 (val), u43 (val), u21 (val)
            if u87.current == 0 then
                u43(u21.icon)
            end
        end,
        v12
    )

    v12 = {u47}
    local v13 = React.useMemo(
        function() -- Line: 118; upvalues: u47 (val)
            local v1 = {}

            for i, j in u47 do
                table.insert(v1, j)
            end

            return v1
        end,
        v12
    )
    local u865 = u35 ~= nil
    v12 = false

    if #v13 < 10 then
        v12 = u865
    end

    local id = if not v13[1] then nil else v13[1].id
    local u166 = React.useCallback(
        function(a1, a2) -- Line: 133; upvalues: u78 (val); types: a1: string, a2: boolean
            u78(function(a1_2) -- Line: 134; upvalues: a1 (val), a2 (val)
                local v1 = table.clone(a1_2)
                v1[a1] = if not a2 then nil else true

                return v1
            end)
        end,
        {}
    )
    local u174 = React.useCallback(
        function() -- Line: 141; upvalues: u87 (val)
            u87.current = u87.current + 1
        end,
        {}
    )
    local u179 = React.useCallback(
        function() -- Line: 145; upvalues: u87 (val)
            u87.current = math.max(0, u87.current - 1)
        end,
        {}
    )
    local v14 = React.useCallback(
        function() -- Line: 149; upvalues: u83 (val)
            u83("")
        end,
        {}
    )
    local v15 = {u865, captureLibrary, delete, id}
    local u210 = React.useCallback(
        function(a1)
            -- Line: 153
            -- upvalues: u865 (val), captureLibrary (val), id (val), delete (val)
            -- types: a1: string
            local v1 = {}

            if u865 then
                table.insert(
                    v1,
                    {id = "capture_library", icon = "icons/common/image", text = captureLibrary}
                )
            end

            if a1 ~= "icon" and a1 ~= id and a1 ~= "empty" then
                table.insert(
                    v1,
                    {id = "delete", icon = "icons/common/trash", text = delete}
                )
            end

            return {{items = v1}}
        end,
        v15
    )
    local v16 = {u842}
    local u232 = React.useCallback(
        function(a1) -- Line: 174; upvalues: u842 (val), u91 (val), u63 (val), u58 (val); types: a1: string
            if u842[a1] then
                return
            end

            if u91.current and a1 ~= "icon" and a1 ~= "empty" then
                return
            end

            u63(a1)
            u58(true)
        end,
        v16
    )
    local useCallback_7 = React.useCallback
    local v17 = {
        u837,
        u821,
        u47,
        u120,
        u35,
        u865,
        u842,
        u174,
        u179,
        u166,
        u14,
        a1.universeId,
    }
    v15 = useCallback_7(
        function(a1_2)
            -- Line: 183
            -- upvalues: u58 (val), u91 (val), u837 (val), u865 (val), u73 (val), editor_2 (val), u35 (val), u842 (val)
            -- upvalues: u47 (val), u174 (val), u166 (val), u48 (val), u821 (val), u53 (val), u120 (val)
            -- upvalues: getGameMediaStore (upval), a1 (val), FFlagMediaSelectorErrorLogging (upval)
            -- upvalues: formatError (upval), u83 (val), u14 (val), u179 (val)
            -- types: a1_2: string
            u58(false)

            if u91.current and u837 ~= "icon" and u837 ~= "empty" then
                return
            end

            if a1_2 == "capture_library" and u865 then
                u73(u837)
                editor_2("captureSelection")

                return
            end

            if a1_2 ~= "delete" then
                return
            end

            local u17 = u837

            if u17 ~= nil and u35 ~= nil and not u842[u17] then
                local u21 = nil
                local v1 = nil

                for i, j in u47 do
                    if j.id == u17 then
                        u21 = i
                        v1 = j
                        break
                    end
                end

                if u21 ~= nil and v1 ~= nil then
                    local u41 = v1

                    if not u41.assetResourceName then
                        return
                    end

                    local assetResourceName = u41.assetResourceName
                    u91.current = true

                    u174()
                    u166(u17, true)

                    u48(function(a1) -- Line: 219; upvalues: u17 (val)
                        local v1 = {}

                        for i, j in a1 do
                            if j.id ~= u17 then
                                table.insert(v1, j)
                            end
                        end

                        return v1
                    end)

                    if u821.kind == "thumbnail" and u821.id == u17 then
                        u53({kind = "icon"})
                    end

                    ;(((u120.removePreview(u35, assetResourceName)):andThen(function()
                        -- Line: 234
                        -- upvalues: getGameMediaStore (upval), a1 (upval)
                        (getGameMediaStore()).fetchGameMedia((tostring(a1.universeId)))
                    end)):catch(function(a1)
                        -- Line: 237
                        -- upvalues: FFlagMediaSelectorErrorLogging (upval), formatError (upval), u83 (upval)
                        -- upvalues: u14 (upval), u48 (upval), u17 (val), u21 (ref), u41 (val)
                        if FFlagMediaSelectorErrorLogging then
                            warn((("[BuildExperience] MediaSelector delete failed: %*"):format((formatError(a1)))))
                            u83(u14.mediaError)
                        end

                        u48(function(a1) -- Line: 242; upvalues: u17 (upval), u21 (upval), u41 (upval)
                            for i, j in a1 do
                                if j.id == u17 then
                                    return a1
                                end
                            end

                            local v1 = table.clone(a1)
                            table.insert(v1, math.min(u21, #v1 + 1), u41)

                            return v1
                        end)
                    end)):finally(function()
                        -- Line: 253
                        -- upvalues: u91 (upval), u166 (upval), u17 (val), u179 (upval)
                        u91.current = false
                        u166(u17, false)
                        u179()
                    end)
                end
            end
        end,
        v17
    )
    v16 = React.useCallback(
        function() -- Line: 276; upvalues: u58 (val)
            u58(false)
        end,
        {}
    )
    v17 = React.useCallback(
        function() -- Line: 280; upvalues: u53 (val)
            u53({kind = "icon"})
        end,
        {}
    )
    local u911 = React.useCallback(
        function(a1) -- Line: 284; upvalues: u53 (val); types: a1: string
            u53({kind = "thumbnail", id = a1})
        end,
        {}
    )
    local v18 = {u232}
    local v19 = React.useCallback(
        function() -- Line: 288; upvalues: u232 (val)
            u232("icon")
        end,
        v18
    )
    local v20 = {u232}
    local v21 = React.useCallback(
        function() -- Line: 292; upvalues: u232 (val)
            u232("empty")
        end,
        v20
    )
    local v22 = {u232}
    local u929 = React.useCallback(
        function(a1) -- Line: 296; upvalues: u232 (val)
            u232(a1)
        end,
        v22
    )
    local useCallback_14 = React.useCallback
    local v23 = {u72, u120, u35, u31, u842, u174, u179, u166, u14, a1.universeId}
    v20 = useCallback_14(
        function(a1_2)
            -- Line: 301
            -- upvalues: u72 (val), u35 (val), u842 (val), editor_2 (val), u73 (val), u113 (val), u97 (val), u174 (val)
            -- upvalues: u166 (val), u53 (val), u48 (val), uploadCaptureAsync (upval), getThumbnailUrlAsync (upval)
            -- upvalues: Promise (upval), u31 (val), createImageAssetAsync (upval), u120 (val), u43 (val)
            -- upvalues: getGameMediaStore (upval), a1 (val), FFlagMediaSelectorErrorLogging (upval)
            -- upvalues: formatError (upval), u83 (val), u14 (val), u179 (val)
            local u1 = u72

            if u1 ~= nil and u35 ~= nil and not u842[u1] then
                local u46, u83_2, v1
                editor_2("editor")
                u73(nil)

                local v2 = nil
                local u12 = nil

                if u1 ~= "icon" and u1 ~= "empty" then
                    v1 = nil

                    for i, j in u113.current, nil, v1 do
                        if j.id == u1 then
                            v2 = i
                            u12 = j
                            break
                        end
                    end

                    if v2 ~= nil and u12 ~= nil then
                        if not u12.assetResourceName then
                            return
                        end

                        if u1 ~= "empty" then
                            u46 = u1
                        else
                            u46 = ("thumbnail_pending_%*"):format(u97.current)
                            u97.current = u97.current + 1
                        end

                        u174()
                        u166(u46, true)

                        if u1 == "icon" then
                            u53({kind = "icon"})
                        elseif u1 ~= "empty" then
                            u48(function(a1) -- Line: 353; upvalues: u1 (val)
                                local v1
                                local v2 = table.clone(a1)

                                for i, j in v2 do
                                    if j.id == u1 then
                                        v1 = {mediaType = "image", id = j.id}
                                        v2[i] = v1

                                        return v2
                                    end
                                end

                                return v2
                            end)
                        else
                            u48(function(a1) -- Line: 342; upvalues: u46 (ref)
                                local v1 = table.clone(a1)
                                table.insert(
                                    v1,
                                    {mediaType = "image", id = u46}
                                )

                                return v1
                            end)

                            u53({kind = "thumbnail", id = u46})
                        end

                        u83_2 = ((uploadCaptureAsync(a1_2)):andThen(function(a1)
                            -- Line: 370
                            -- upvalues: getThumbnailUrlAsync (upval)
                            return getThumbnailUrlAsync(a1.assetId)
                        end)):andThen(function(a1)
                            -- Line: 373
                            -- upvalues: Promise (upval), u31 (upval), createImageAssetAsync (upval), u1 (val)
                            if typeof(a1) == "table" and a1.status == "in_review" then
                                return Promise.reject({code = "IN_REVIEW", message = "Capture is under moderation review"})
                            end

                            local imageUrl = a1.imageUrl
                            local v1 = if not u31 then
                                nil
                            else
                                {
                                    creatorType = u31.creatorType,
                                    creatorTargetId = u31.creatorTargetId,
                                }

                            return (createImageAssetAsync(imageUrl, nil, u1 == "icon", v1)):andThen(function(a1)
                                -- Line: 387
                                -- upvalues: imageUrl (val)
                                return {
                                    imageAssetId = tostring(a1.assetId),
                                    displayUrl = imageUrl,
                                }
                            end)
                        end)
                        v1 = u83_2:andThen(function(a1) -- Line: 395
                            return a1.imageAssetId
                        end)

                        ;((((if u1 ~= "icon" then if u1 ~= "empty" then u120.replacePreview(u35, v1, u12.assetResourceName) else u120.addPreview(u35, v1) else u120.setIcon(u35, v1)):andThen(function()
                            -- Line: 413
                            -- upvalues: u83_2 (val)
                            return u83_2
                        end)):andThen(function(a1_2)
                            -- Line: 416
                            -- upvalues: u1 (val), u43 (upval), u48 (upval), u46 (ref), u53 (upval)
                            -- upvalues: getGameMediaStore (upval), a1 (upval)
                            -- types: a1_2: table
                            if u1 ~= "icon" then
                                local imageAssetId = a1_2.imageAssetId
                                u48(function(a1) -- Line: 424; upvalues: u46 (upval), imageAssetId (val), a1_2 (val)
                                    local v1
                                    local v2 = table.clone(a1)

                                    for i, j in v2 do
                                        if j.id == u46 then
                                            v1 = {
                                                mediaType = "image",
                                                id = imageAssetId,
                                                assetSource = a1_2.displayUrl,
                                                assetResourceName = ("assets/%*"):format(a1_2.imageAssetId),
                                            }
                                            v2[i] = v1

                                            return v2
                                        end
                                    end

                                    return v2
                                end)

                                u53(function(a1) -- Line: 439; upvalues: u46 (upval), imageAssetId (val)
                                    if a1.kind == "thumbnail" and a1.id == u46 then
                                        return {kind = "thumbnail", id = imageAssetId}
                                    end

                                    return a1
                                end)
                            else
                                u43(a1_2.displayUrl)
                            end

                            getGameMediaStore().fetchGameMedia((tostring(a1.universeId)))
                        end)):catch(function(a1)
                            -- Line: 448
                            -- upvalues: FFlagMediaSelectorErrorLogging (upval), formatError (upval), u83 (upval)
                            -- upvalues: u14 (upval), u1 (val), u48 (upval), u46 (ref), u53 (upval), u12 (ref)
                            if FFlagMediaSelectorErrorLogging then
                                warn((("[BuildExperience] MediaSelector upload failed: %*"):format((formatError(a1)))))
                                u83(u14.mediaError)
                            end

                            if u1 == "icon" then
                                return
                            end

                            if u1 == "empty" then
                                u48(function(a1) -- Line: 456; upvalues: u46 (upval)
                                    local v1 = {}

                                    for i, j in a1 do
                                        if j.id ~= u46 then
                                            table.insert(v1, j)
                                        end
                                    end

                                    return v1
                                end)

                                u53(function(a1) -- Line: 465; upvalues: u46 (upval)
                                    if a1.kind == "thumbnail" and a1.id == u46 then
                                        return {kind = "icon"}
                                    end

                                    return a1
                                end)

                                return
                            end

                            local u23 = u12
                            u48(function(a1) -- Line: 472; upvalues: u46 (upval), u23 (val)
                                local v1 = table.clone(a1)

                                for i, j in v1 do
                                    if j.id == u46 then
                                        v1[i] = u23
                                        return v1
                                    end
                                end

                                return v1
                            end)
                        end)):finally(function() -- Line: 484; upvalues: u166 (upval), u46 (ref), u179 (upval)
                            u166(u46, false)
                            u179()
                        end)

                        return
                    end

                    return
                end

                if u1 ~= "empty" then
                    u46 = u1
                else
                    u46 = ("thumbnail_pending_%*"):format(u97.current)
                    u97.current = u97.current + 1
                end

                u174()
                u166(u46, true)

                if u1 == "icon" then
                    u53({kind = "icon"})
                elseif u1 ~= "empty" then
                    u48(function(a1) -- Line: 353; upvalues: u1 (val)
                        local v1
                        local v2 = table.clone(a1)

                        for i, j in v2 do
                            if j.id == u1 then
                                v1 = {mediaType = "image", id = j.id}
                                v2[i] = v1

                                return v2
                            end
                        end

                        return v2
                    end)
                else
                    u48(function(a1) -- Line: 342; upvalues: u46 (ref)
                        local v1 = table.clone(a1)
                        table.insert(
                            v1,
                            {mediaType = "image", id = u46}
                        )

                        return v1
                    end)

                    u53({kind = "thumbnail", id = u46})
                end

                u83_2 = ((uploadCaptureAsync(a1_2)):andThen(function(a1)
                    -- Line: 370
                    -- upvalues: getThumbnailUrlAsync (upval)
                    return getThumbnailUrlAsync(a1.assetId)
                end)):andThen(function(a1)
                    -- Line: 373
                    -- upvalues: Promise (upval), u31 (upval), createImageAssetAsync (upval), u1 (val)
                    if typeof(a1) == "table" and a1.status == "in_review" then
                        return Promise.reject({code = "IN_REVIEW", message = "Capture is under moderation review"})
                    end

                    local imageUrl = a1.imageUrl
                    local v1 = if not u31 then
                        nil
                    else
                        {
                            creatorType = u31.creatorType,
                            creatorTargetId = u31.creatorTargetId,
                        }

                    return (createImageAssetAsync(imageUrl, nil, u1 == "icon", v1)):andThen(function(a1)
                        -- Line: 387
                        -- upvalues: imageUrl (val)
                        return {imageAssetId = tostring(a1.assetId), displayUrl = imageUrl}
                    end)
                end)
                v1 = u83_2:andThen(function(a1) -- Line: 395
                    return a1.imageAssetId
                end)

                ;((((if u1 ~= "icon" then if u1 ~= "empty" then u120.replacePreview(u35, v1, u12.assetResourceName) else u120.addPreview(u35, v1) else u120.setIcon(u35, v1)):andThen(function()
                    -- Line: 413
                    -- upvalues: u83_2 (val)
                    return u83_2
                end)):andThen(function(a1_2)
                    -- Line: 416
                    -- upvalues: u1 (val), u43 (upval), u48 (upval), u46 (ref), u53 (upval), getGameMediaStore (upval)
                    -- upvalues: a1 (upval)
                    -- types: a1_2: table
                    if u1 ~= "icon" then
                        local imageAssetId = a1_2.imageAssetId
                        u48(function(a1) -- Line: 424; upvalues: u46 (upval), imageAssetId (val), a1_2 (val)
                            local v1
                            local v2 = table.clone(a1)

                            for i, j in v2 do
                                if j.id == u46 then
                                    v1 = {
                                        mediaType = "image",
                                        id = imageAssetId,
                                        assetSource = a1_2.displayUrl,
                                        assetResourceName = ("assets/%*"):format(a1_2.imageAssetId),
                                    }
                                    v2[i] = v1

                                    return v2
                                end
                            end

                            return v2
                        end)

                        u53(function(a1) -- Line: 439; upvalues: u46 (upval), imageAssetId (val)
                            if a1.kind == "thumbnail" and a1.id == u46 then
                                return {kind = "thumbnail", id = imageAssetId}
                            end

                            return a1
                        end)
                    else
                        u43(a1_2.displayUrl)
                    end

                    getGameMediaStore().fetchGameMedia((tostring(a1.universeId)))
                end)):catch(function(a1)
                    -- Line: 448
                    -- upvalues: FFlagMediaSelectorErrorLogging (upval), formatError (upval), u83 (upval), u14 (upval)
                    -- upvalues: u1 (val), u48 (upval), u46 (ref), u53 (upval), u12 (ref)
                    if FFlagMediaSelectorErrorLogging then
                        warn((("[BuildExperience] MediaSelector upload failed: %*"):format((formatError(a1)))))
                        u83(u14.mediaError)
                    end

                    if u1 == "icon" then
                        return
                    end

                    if u1 == "empty" then
                        u48(function(a1) -- Line: 456; upvalues: u46 (upval)
                            local v1 = {}

                            for i, j in a1 do
                                if j.id ~= u46 then
                                    table.insert(v1, j)
                                end
                            end

                            return v1
                        end)

                        u53(function(a1) -- Line: 465; upvalues: u46 (upval)
                            if a1.kind == "thumbnail" and a1.id == u46 then
                                return {kind = "icon"}
                            end

                            return a1
                        end)

                        return
                    end

                    local u23 = u12
                    u48(function(a1) -- Line: 472; upvalues: u46 (upval), u23 (val)
                        local v1 = table.clone(a1)

                        for i, j in v1 do
                            if j.id == u46 then
                                v1[i] = u23
                                return v1
                            end
                        end

                        return v1
                    end)
                end)):finally(function() -- Line: 484; upvalues: u166 (upval), u46 (ref), u179 (upval)
                    u166(u46, false)
                    u179()
                end)
            end
        end,
        v23
    )
    local u364 = React.useCallback(
        function() -- Line: 503; upvalues: editor_2 (val), u73 (val)
            editor_2("editor")
            u73(nil)
        end,
        {}
    )
    local useEffect_3 = React.useEffect
    local v24 = {editor, u364, a1.backHandlerRef}

    useEffect_3(
        function() -- Line: 508; upvalues: a1 (val), editor (val), u364 (val)
            local backHandlerRef = a1.backHandlerRef

            if backHandlerRef then
                backHandlerRef.current = if editor ~= "captureSelection" then nil else u364
            end

            return function() -- Line: 513; upvalues: backHandlerRef (val)
                if backHandlerRef then
                    backHandlerRef.current = nil
                end
            end
        end,
        v24
    )

    v24 = {u837, u210}
    v23 = React.useMemo(
        function() -- Line: 520; upvalues: u837 (val), u210 (val)
            if not u837 then
                return {{items = {}}}
            end

            return u210(u837)
        end,
        v24
    )

    if editor == "captureSelection" then
        return (React.createElement(
            CaptureSelectionView,
            {captureSource = v11.current, onCaptureConfirmed = v20}
        ))
    end

    local mediaType = nil
    local assetSource = nil
    local v25 = false
    local v26 = false

    if u821.kind == "icon" then
        v25 = true
        assetSource = v8
        mediaType = "image"
        v26 = u842.icon or false
    elseif u821.kind == "thumbnail" then
        for i, j in v13 do
            if j.id == u821.id then
                mediaType = j.mediaType
                assetSource = j.assetSource
                v26 = u842[j.id] or false
                break
            end
        end
    end

    local v27 = {}
    local v28 = v9 and u837 == "icon"
    v27.IconSlot = React.createElement(
        FilmstripSlot,
        {
            aspectRatio = "square",
            mediaType = "image",
            isFilled = true,
            LayoutOrder = 1,
            assetSource = v8,
            isSelected = u821.kind == "icon",
            isLoading = u842.icon or false,
            isMenuOpen = v28,
            menuItems = if not v28 then nil else v23,
            onMenuActivated = v15,
            onMenuClose = v16,
            onSelect = v17,
            onEditPressed = if not u865 then nil else v19,
        }
    )
    local v29 = v13
    local v30 = nil
    local v31 = nil

    for k, n in v29, v30, v31 do
        local id_2 = n.id
        v1 = false

        if u821.kind == "thumbnail" then
            v1 = u821.id == id_2
        end

        v2 = v9 and u837 == id_2
        createElement_10 = React.createElement
        v3 = {
            aspectRatio = "wide",
            isFilled = true,
            mediaType = n.mediaType,
            assetSource = n.assetSource,
            isSelected = v1,
            isLoading = u842[id_2] or false,
            isMenuOpen = v2,
        }
        v3.menuItems = if not v2 then nil else v23
        v3.onMenuActivated = v15
        v3.onMenuClose = v16

        function v3.onSelect() -- Line: 590; upvalues: u911 (val), id_2 (val)
            u911(id_2)
        end

        v3.onEditPressed = if u865 then
            function() -- Line: 594; upvalues: u929 (val), id_2 (val)
                u929(id_2)
            end
        else
            if id_2 == id then
                nil
            else
                function() -- Line: 594; upvalues: u929 (val), id_2 (val)
                    u929(id_2)
                end
        v3.LayoutOrder = k + 1
        v27[id_2] = (createElement_10(FilmstripSlot, v3))
    end

    if v12 then
        v29 = v9 and u837 == "empty"
        v27.EmptySlot = React.createElement(
            FilmstripSlot,
            {
                aspectRatio = "wide",
                isFilled = false,
                isSelected = false,
                isMenuOpen = v29,
                menuItems = if not v29 then nil else v23,
                onMenuActivated = v15,
                onMenuClose = v16,
                onSelect = v21,
                onEmptySlotPressed = v21,
                LayoutOrder = #v13 + 2,
            }
        )
    end

    return React.createElement(
        View,
        {tag = "col gap-xlarge size-full"},
        {
            ErrorSnackbar = if not FFlagMediaSelectorErrorLogging or v10 == "" then
                nil
            else
                React.createElement(
                    View,
                    {tag = "row align-x-center size-full-0 auto-y padding-x-large", LayoutOrder = 0},
                    {
                        Snackbar = React.createElement(
                            Snackbar_DEPRECATED,
                            {testId = "MediaSelector.error-snackbar", title = v10, onClose = v14}
                        ),
                    }
                ),
            Preview = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    testId = "MediaSelector.Preview",
                    tag = {
                        ["align-x-center align-y-center fill size-full-0"] = true,
                        ["composition-content-body padding-y-xxlarge"] = true,
                    },
                },
                {
                    PreviewContent = React.createElement(
                        MediaPreview,
                        {
                            mediaType = mediaType,
                            assetSource = assetSource,
                            isIcon = v25,
                            isLoading = v26,
                        }
                    ),
                }
            ),
            Filmstrip = React.createElement(
                ScrollView,
                {
                    tag = "size-full-0 auto-y",
                    LayoutOrder = 2,
                    testId = "MediaSelector.Filmstrip",
                    padding = {
                        top = UDim.new(0, v7.Padding.XXLarge),
                        bottom = UDim.new(0, v7.Padding.XXLarge),
                        left = UDim.new(0, v4.margin),
                        right = UDim.new(0, v4.margin),
                    },
                    layout = {
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDim.new(0, v7.Gap.Medium),
                    },
                    scroll = {
                        AutomaticCanvasSize = Enum.AutomaticSize.X,
                        CanvasSize = UDim2.new(0, 0, 1, 0),
                        ScrollingDirection = Enum.ScrollingDirection.X,
                        scrollBarVisibility = Foundation.Enums.Visibility.None,
                    },
                },
                v27
            ),
        }
    )
end