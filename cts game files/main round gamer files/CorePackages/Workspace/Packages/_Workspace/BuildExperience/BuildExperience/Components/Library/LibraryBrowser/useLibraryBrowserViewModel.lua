-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryBrowser.useLibraryBrowserViewModel
-- Decompile time: 9.27 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

require(BuildExperience.Stores.BuildLibrary.createBuildLibraryStore)

local LibraryCategories = require(script.Parent.Parent.LibraryCategories)
require(script.Parent.LibraryBrowserView)
require(script.Parent.Parent.LibraryTypes)

local useLibraryStrings = require(script.Parent.Parent.useLibraryStrings)
local useLibraryItems = require(script.Parent.Parent.useLibraryItems)
local getFolderPreview = require(script.Parent.Parent.getFolderPreview)

require(script.Parent.Parent.LibraryWorldCutout.LibraryWorldCutoutView)

local useLibraryTilePlayback = require(script.Parent.Parent.useLibraryTilePlayback)
local getLibraryTileSoundId = require(script.Parent.Parent.getLibraryTileSoundId)
local FFlagBuildExperienceLibraryTilePlayback = require(BuildExperience.Flags.FFlagBuildExperienceLibraryTilePlayback)

local function useCarousel(a1, a2, a3, a4)
    -- Line: 43
    -- upvalues: useLibraryItems (val), React (val)
    -- types: a2: table, a4: string
    local v1, v2, u12 = useLibraryItems(a1, a2, a3, a4, 6)
    local v3 = {u12}

    return {
        items = v1,
        hasMore = v2,
        onScrollChanged = React.useCallback(
            function(a1) -- Line: 50; upvalues: u12 (val); types: a1: userdata
                if 0 < a1.AbsoluteWindowSize.X and 0 < a1.AbsoluteCanvasSize.X then
                    local v1 = a1.CanvasPosition.X + a1.AbsoluteWindowSize.X

                    if a1.AbsoluteCanvasSize.X - 192 <= v1 then
                        u12()
                    end
                end
            end,
            v3
        ),
    }
end

return function(a1)
    -- Line: 63
    -- upvalues: useLibraryStrings (val), SignalsReact (val), useCarousel (val)
    -- upvalues: FFlagBuildExperienceLibraryTilePlayback (val), getLibraryTileSoundId (val)
    -- upvalues: useLibraryTilePlayback (val), LibraryCategories (val), getFolderPreview (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6
    local v7 = useLibraryStrings()
    local v8 = SignalsReact.useSignalState(a1.library.getItems)
    local query = a1.query
    local v9 = useCarousel(a1.library, v8, "Model", query)
    local v10 = useCarousel(a1.library, v8, "Image", query)
    local v11 = useCarousel(a1.library, v8, "Sound", query)
    local v12 = {Model = v9, Image = v10, Sound = v11}
    local v13 = {}
    local v14 = nil
    local v15 = nil

    for i, j in v12, v14, v15 do
        for k, n in j.items do
            table.insert(v13, n)
        end
    end

    local v16 = if not a1.isReady then "Loading" else "Ready"
    local u303 = nil

    if FFlagBuildExperienceLibraryTilePlayback then
        v15 = {}

        for m, i5 in v11.items do
            v1 = getLibraryTileSoundId(i5)

            if v1 ~= nil then
                table.insert(v15, v1)
            end
        end

        u303 = useLibraryTilePlayback({surface = "Browser", isOpen = a1.isOpen ~= false, visibleSoundIds = v15})
    end

    v15 = {}

    for i6, i7 in LibraryCategories.fromItems(v13, v7) do
        v1 = v12[i7.itemKind]
        v2 = {}
        v4 = nil
        v5 = nil

        for i8, i9 in v1.items, v4, v5 do
            if u303 == nil then
                u174 = nil
            else
                local u174 = getLibraryTileSoundId(i9)
            end

            v6 = {
                tileKey = ("library-item-%*"):format(i9.id),
                itemId = i9.id,
                itemKind = i9.kind,
            }
            v6.isFolder = i9.className == "Folder"
            v6.folderPreview = getFolderPreview(i9, v8)
            v6.displayName = i9.displayName
            v6.unavailableText = v7.modelUnavailable
            v6.thumbnail = i9.image
            v6.model = i9.model
            v6.onActivated = if a1.onOpenItem ~= nil then
                function() -- Line: 111; upvalues: i9 (val), a1 (val)
                    if i9.className ~= "Folder" then
                        if a1.onOpenItem ~= nil then
                            a1.onOpenItem(i9.id, i9.kind)
                        end

                        return
                    end

                    if a1.onOpenCategory == nil then
                        return
                    end

                    a1.onOpenCategory(i9.kind, i9.id, i9.displayName, i9.id)
                end
            else
                if a1.onOpenCategory ~= nil then
                    function() -- Line: 111; upvalues: i9 (val), a1 (val)
                        if i9.className ~= "Folder" then
                            if a1.onOpenItem ~= nil then
                                a1.onOpenItem(i9.id, i9.kind)
                            end

                            return
                        end

                        if a1.onOpenCategory == nil then
                            return
                        end

                        a1.onOpenCategory(i9.kind, i9.id, i9.displayName, i9.id)
                    end
                else
                    nil
            v6.isSoundPlaying = if u303 == nil then
                nil
            else
                if u174 == nil then nil else u303.playingSoundId == u174
            v6.onTogglePlayback = if u303 == nil then
                nil
            else
                if u174 == nil then
                    nil
                else
                    function() -- Line: 124; upvalues: u303 (ref), u174 (val)
                        u303.onTogglePlayback(u174)
                    end

            table.insert(v2, v6)
        end

        v3 = if a1.onOpenCategory ~= nil then
            function() -- Line: 132; upvalues: a1 (val), i7 (val)
                a1.onOpenCategory(i7.itemKind, i7.key, i7.title)
            end
        else
            nil
        table.insert(
            v15,
            {
                categoryKey = i7.key,
                itemKind = i7.itemKind,
                title = i7.title,
                items = v2,
                status = v16,
                hasMore = v1.hasMore,
                onScrollChanged = v1.onScrollChanged,
                onOpenCategory = v3,
            }
        )
    end

    return {categories = v15, status = v16, strings = v7, worldCutout = a1.worldCutout}
end