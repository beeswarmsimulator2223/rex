-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryCategory.useLibraryCategoryViewModel
-- Decompile time: 11.60 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local SignalsReact = require(Parent.SignalsReact)

require(script.Parent.Parent.LibraryCategories)
require(script.Parent.LibraryCategoryView)
require(BuildExperience.Stores.BuildLibrary.createBuildLibraryStore)
require(script.Parent.Parent.LibraryTypes)

local useLibraryStrings = require(script.Parent.Parent.useLibraryStrings)
local useLibraryItems = require(script.Parent.Parent.useLibraryItems)
local getFolderPreview = require(script.Parent.Parent.getFolderPreview)
local useLibraryTilePlayback = require(script.Parent.Parent.useLibraryTilePlayback)
local getLibraryTileSoundId = require(script.Parent.Parent.getLibraryTileSoundId)
local FFlagBuildExperienceLibraryTilePlayback = require(BuildExperience.Flags.FFlagBuildExperienceLibraryTilePlayback)

return function(a1)
    -- Line: 35
    -- upvalues: useLibraryStrings (val), SignalsReact (val), useLibraryItems (val)
    -- upvalues: FFlagBuildExperienceLibraryTilePlayback (val), getLibraryTileSoundId (val)
    -- upvalues: useLibraryTilePlayback (val), getFolderPreview (val)
    -- types: a1: table
    local v1, v2
    local v3 = useLibraryStrings()
    local v4 = SignalsReact.useSignalState(a1.library.getItems)
    local v5, v6, v7 = useLibraryItems(a1.library, v4, a1.itemKind, a1.query, 24, a1.categoryKey, a1.folderId)
    local u206 = nil

    if FFlagBuildExperienceLibraryTilePlayback then
        local v8
        v2 = {}

        for i, j in v5 do
            v8 = getLibraryTileSoundId(j)

            if v8 ~= nil then
                table.insert(v2, v8)
            end
        end

        u206 = useLibraryTilePlayback({surface = "Category", isOpen = a1.isOpen ~= false, visibleSoundIds = v2})
    end

    v2 = {}
    local v9 = nil
    local v10 = nil

    for k, n in v5, v9, v10 do
        if u206 == nil then
            u95 = nil
        else
            local u95 = getLibraryTileSoundId(n)
        end

        v1 = {
            tileKey = ("library-item-%*"):format(n.id),
            itemId = n.id,
            itemKind = n.kind,
        }
        v1.isFolder = n.className == "Folder"
        v1.folderPreview = getFolderPreview(n, v4)
        v1.displayName = n.displayName
        v1.unavailableText = v3.modelUnavailable
        v1.thumbnail = n.image
        v1.model = n.model

        function v1.onActivated() -- Line: 76; upvalues: n (val), a1 (val)
            if n.className ~= "Folder" then
                a1.onOpenItem(n.id, n.kind)
                return
            end

            if a1.onOpenCategory == nil then
                return
            end

            a1.onOpenCategory(n.kind, n.id, n.displayName, n.id)
        end

        v1.isSoundPlaying = if u206 == nil then
            nil
        else
            if u95 == nil then nil else u206.playingSoundId == u95
        v1.onTogglePlayback = if u206 == nil then
            nil
        else
            if u95 == nil then
                nil
            else
                function() -- Line: 89; upvalues: u206 (ref), u95 (val)
                    u206.onTogglePlayback(u95)
                end

        table.insert(v2, v1)
    end

    local v11 = {
        items = v2,
        status = if not a1.isReady then "Loading" else "Ready",
        hasMore = a1.isReady and v6,
    }
    v9 = {}
    local searchEmpty = if a1.query == "" then v3.empty else v3.searchEmpty
    v9.empty = searchEmpty
    v11.strings = v9
    v11.onLoadMore = v7

    return v11
end