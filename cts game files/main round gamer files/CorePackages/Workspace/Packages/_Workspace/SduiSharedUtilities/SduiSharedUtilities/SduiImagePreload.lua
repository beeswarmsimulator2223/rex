-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiImagePreload
-- Decompile time: 16.53 ms

local ContentProvider = game:GetService("ContentProvider")
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiLogger = SduiCoreSystem.SduiLogger
local SharedFlags = require(Parent.SharedFlags)
local isRobloxContentUrl = require(SduiSharedUtilities.isRobloxContentUrl)

local function peek(a1, a2) -- Line: 50; types: a2: string
    if type(a1) == "table" then
        return (rawget(a1, a2))
    end

    return nil
end

local function readSignal(a1) -- Line: 54
    if type(a1) ~= "function" then
        return nil
    end

    local success, err = pcall(a1, false)

    if success and type(err) == "table" then
        return err.data
    end

    return nil
end

local function readProp(a1, a2) -- Line: 65; types: a2: string
    local propSignals = a1.propSignals

    if propSignals and propSignals[a2] ~= nil then
        local v1 = propSignals[a2]

        if type(v1) ~= "function" then
            return nil
        end

        local success, err = pcall(v1, false)

        if success and type(err) == "table" then
            return err.data
        end

        return nil
    end

    local nestedComponentConfigs = a1.nestedComponentConfigs

    if nestedComponentConfigs and nestedComponentConfigs[a2] ~= nil then
        return nestedComponentConfigs[a2]
    end

    local props = a1.props

    if props then
        return props[a2]
    end

    return nil
end

local function isHidden(a1) -- Line: 79
    local data
    local v1 = if type(a1) ~= "table" then nil else rawget(a1, "isComponentFilteredSignal")

    if type(v1) == "function" then
        local success, err = pcall(v1, false)
        data = if not success then nil else if type(err) ~= "table" then nil else err.data
    else
        data = nil
    end

    return data == true
end

local function isFull(a1) -- Line: 83; types: a1: table
    return a1.maxImages <= #a1.urls
end

local visitConfig = nil

local function visitList(a1, a2) -- Line: 89; upvalues: visitConfig (ref); types: a1: table, a2: table
    local v1
    a2.listDepth = a2.listDepth + 1
    local v2 = if not (a2.listDepth <= 2) then 4 else 8
    local v3 = 0
    local v4 = nil
    local v5 = nil
    local v6 = a2

    for i, j in a1, v4, v5 do
        if v6.maxImages <= #v6.urls or v2 <= v3 then
            break
        end

        v1 = if type(j) ~= "table" then nil else rawget(j, "isBlank")

        if v1 ~= true then
            v1 = #v6.urls
            visitConfig(j, v6)

            v3 = if not (v1 < #v6.urls) then v3 + 1 else 0
        end
    end

    v6.listDepth = v6.listDepth - 1
end

local function visitChildren(a1, a2) -- Line: 110; upvalues: visitConfig (ref), visitList (val); types: a2: table
    local data, err, nestedComponentConfigs, propSignals, props, success, v1, v2, v3

    if type(if type(a1) ~= "table" then nil else rawget(a1, "componentPropNames")) ~= "table" then
        return
    end

    local v4 = nil
    local v5 = nil
    local v6 = a2

    for i, j in v3, v4, v5 do
        if v6.maxImages <= #v6.urls then
            break
        end

        propSignals = v1.propSignals

        if not propSignals or propSignals[j] == nil then
            nestedComponentConfigs = v1.nestedComponentConfigs

            if not nestedComponentConfigs or nestedComponentConfigs[j] == nil then
                props = v1.props
                data = if not props then nil else props[j]
            else
                data = nestedComponentConfigs[j]
            end
        else
            v2 = propSignals[j]

            if type(v2) == "function" then
                success, err = pcall(v2, false)
                data = if not success then nil else if type(err) ~= "table" then nil else err.data
            else
                data = nil
            end
        end

        if type(data) == "table" then
            if (if type(data) ~= "table" then nil else rawget(data, "clientHints")) == nil then
                visitList(data, v6)
            else
                visitConfig(data, v6)
            end
        end
    end
end

function visitConfig(a1, a2) -- Line: 131; upvalues: isRobloxContentUrl (val), visitChildren (val); types: a2: table
    if a2.maxImages <= #a2.urls then
        return
    end

    local v1 = if type(a1) ~= "table" then nil else rawget(a1, "clientHints")

    if type(v1) == "table" then
        local data
        local v2 = if type(a1) ~= "table" then nil else rawget(a1, "isComponentFilteredSignal")

        if type(v2) == "function" then
            local success, err = pcall(v2, false)
            data = if not success then nil else if type(err) ~= "table" then nil else err.data
        else
            data = nil
        end

        if not (data == true) then
            local data_2

            if not v1.preload_image then
                visitChildren(a1, a2)
                return
            end

            local propSignals = a1.propSignals

            if not propSignals or propSignals.image == nil then
                local nestedComponentConfigs = a1.nestedComponentConfigs

                if not nestedComponentConfigs or nestedComponentConfigs.image == nil then
                    local props = a1.props
                    data_2 = if not props then nil else props.image
                else
                    data_2 = nestedComponentConfigs.image
                end
            else
                local image = propSignals.image

                if type(image) == "function" then
                    local success_2, err_2 = pcall(image, false)
                    data_2 = if not success_2 then
                        nil
                    else
                        if type(err_2) ~= "table" then nil else err_2.data
                else
                    data_2 = nil
                end
            end

            if isRobloxContentUrl(data_2) and not a2.seen[data_2] then
                a2.seen[data_2] = true
                table.insert(a2.urls, data_2)
            end
        end
    end
end

local function collectPreloadImageUrls(a1, a2) -- Line: 155; upvalues: visitList (val); types: a1: table, a2: number
    local v1 = {listDepth = 0, urls = {}, seen = {}, maxImages = a2}
    visitList(a1, v1)

    return v1.urls
end

local function reportFailure(a1, a2, a3)
    -- Line: 167
    -- upvalues: SduiLogger (val), SduiErrors (val)
    -- types: a1: string, a3: string
    SduiLogger.reportError(
        SduiErrors.SduiErrorType.FailedToProcessClientHints,
        {name = a3, parserName = ("preload_image.%*"):format(a1), message = tostring(a2)},
        a3
    )
end

local u33 = {}

return {
    collectPreloadImageUrls = collectPreloadImageUrls,
    preloadImages = function(a1, a2, a3)
        -- Line: 182
        -- upvalues: SharedFlags (val), u33 (val), collectPreloadImageUrls (val), SduiLogger (val), SduiErrors (val)
        -- upvalues: ContentProvider (val)
        -- types: a1: table, a2: string, a3: string
        local FIntHomeThumbnailPrefetchMaxEntries = SharedFlags.FIntHomeThumbnailPrefetchMaxEntries

        if FIntHomeThumbnailPrefetchMaxEntries <= 0 then
            return
        end

        u33[a2] = a1
        task.defer(function()
            -- Line: 190
            -- upvalues: u33 (upval), a2 (val), a1 (val), collectPreloadImageUrls (upval)
            -- upvalues: FIntHomeThumbnailPrefetchMaxEntries (val), a3 (val), SduiLogger (upval), SduiErrors (upval)
            -- upvalues: ContentProvider (upval)
            local ImageLabel

            if u33[a2] ~= a1 then
                return
            end

            u33[a2] = nil
            local success, err = pcall(collectPreloadImageUrls, a1, FIntHomeThumbnailPrefetchMaxEntries)

            if not success then
                SduiLogger.reportError(
                    SduiErrors.SduiErrorType.FailedToProcessClientHints,
                    {
                        parserName = "preload_image.collectUrls",
                        name = a3,
                        message = tostring(err),
                    },
                    a3
                )
                return
            end

            if #err == 0 then
                return
            end

            local u28 = table.create(#err)

            for i, j in err do
                ImageLabel = Instance.new("ImageLabel")
                ImageLabel.Image = j
                u28[i] = ImageLabel
            end

            local success_2, err_2 = pcall(function() -- Line: 214; upvalues: ContentProvider (upval), u28 (val)
                ContentProvider:PreloadAsync(u28)
            end)

            for k, n in u28 do
                n:Destroy()
            end

            if not success_2 then
                SduiLogger.reportError(
                    SduiErrors.SduiErrorType.FailedToProcessClientHints,
                    {
                        parserName = "preload_image.PreloadAsync",
                        name = a3,
                        message = tostring(err_2),
                    },
                    a3
                )
            end
        end)
    end,
}