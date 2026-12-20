-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperiencePlaytestLaunch.BuildExperiencePlaytestLaunch.BuildModeLaunch.BuildModeLaunch
-- Decompile time: 10.58 ms

local HttpService = game:GetService("HttpService")
local MemStorageService = game:GetService("MemStorageService")
local NotificationService = game:GetService("NotificationService")
local BuildExperiencePlaytestLaunch = script:FindFirstAncestor("BuildExperiencePlaytestLaunch")
local SharedFlags = require(BuildExperiencePlaytestLaunch.Parent.SharedFlags)
local FFlagBuildExperienceLibrary = SharedFlags.FFlagBuildExperienceLibrary
local FFlagBuildExperienceLibraryAppTheme = SharedFlags.FFlagBuildExperienceLibraryAppTheme
local FFlagBuildModeLaunchKeepsWrittenPayload = require(BuildExperiencePlaytestLaunch.Flags.FFlagBuildModeLaunchKeepsWrittenPayload)

local function normalizeSelectedTheme(a1) -- Line: 22
    if type(a1) ~= "string" then
        return nil
    end

    local v1 = string.lower(a1)

    if v1 ~= "light" and v1 ~= "dark" then
        return nil
    end

    return v1
end

local function normalizeThemeName(a1) -- Line: 32
    if type(a1) == "string" and a1 ~= "" then
        return a1
    end

    return nil
end

local function getGamePlaceId() -- Line: 36
    return game.PlaceId
end

local u33 = {}
u33.__index = u33

function u33.new(a1) -- Line: 57; upvalues: getGamePlaceId (val), u33 (val); types: a1: function?
    return (setmetatable(
        {getCurrentPlaceId = a1 or getGamePlaceId},
        u33
    ))
end

function u33.set(a1, a2, a3, a4)
    -- Line: 71
    -- upvalues: FFlagBuildExperienceLibrary (val), FFlagBuildExperienceLibraryAppTheme (val), NotificationService (val)
    -- upvalues: FFlagBuildModeLaunchKeepsWrittenPayload (val), MemStorageService (val), HttpService (val)
    -- types: a2: string?, a3: number?, a4: boolean?
    local v1 = {hasBuildMode = true}

    if a4 then
        v1.teamTestPlaceId = a3
    end

    if FFlagBuildExperienceLibrary then
        local cachedSelectedTheme_2 = if not FFlagBuildExperienceLibraryAppTheme then
            nil
        else
            if a1.appThemeName ~= nil then nil else a1.cachedSelectedTheme

        if not cachedSelectedTheme_2 then
            local SelectedTheme = NotificationService.SelectedTheme

            if type(SelectedTheme) ~= "string" then
                cachedSelectedTheme_2 = nil
            else
                local v2 = string.lower(SelectedTheme)
                cachedSelectedTheme_2 = if v2 == "light" then v2 else if v2 ~= "dark" then nil else v2
            end

            if not cachedSelectedTheme_2 then
                cachedSelectedTheme_2 = a1.cachedSelectedTheme
            end
        end

        a1.cachedSelectedTheme = cachedSelectedTheme_2
        v1.selectedTheme = a1.cachedSelectedTheme

        if FFlagBuildExperienceLibraryAppTheme then
            local appThemeName = a1.appThemeName or a1.cachedThemeName
            a1.cachedThemeName = appThemeName
            v1.themeName = a1.cachedThemeName
        end

        v1.chatSessionId = a2
        v1.chatPlaceId = a3
    end

    if not FFlagBuildModeLaunchKeepsWrittenPayload then
        a1.cachedResult = nil
    else
        v1.targetPlaceId = a3
        a1.cachedResult = true
        a1.cachedTeamTestPlaceId = v1.teamTestPlaceId

        if FFlagBuildExperienceLibrary then
            a1.cachedChatSessionId = if a2 == "" then nil else if a3 == nil then nil else a2
            a1.cachedChatPlaceId = if a1.cachedChatSessionId == nil then nil else a3
        end
    end

    MemStorageService:SetItem("BuildExperienceLaunchData", (HttpService:JSONEncode(v1)))
end

function u33.clear(a1) -- Line: 111; upvalues: MemStorageService (val)
    a1.cachedResult = nil
    MemStorageService:SetItem("BuildExperienceLaunchData", "")
end

function u33:hasBuildMode()
    -- Line: 116
    -- upvalues: FFlagBuildExperienceLibrary (val), FFlagBuildExperienceLibraryAppTheme (val), MemStorageService (val)
    -- upvalues: HttpService (val), FFlagBuildModeLaunchKeepsWrittenPayload (val)
    if self.cachedResult ~= nil then
        return self.cachedResult
    end

    if FFlagBuildExperienceLibrary then
        self.cachedSelectedTheme = nil

        if FFlagBuildExperienceLibraryAppTheme then
            self.cachedThemeName = nil
        end

        self.cachedChatSessionId = nil
        self.cachedChatPlaceId = nil
    end

    self.cachedTeamTestPlaceId = nil
    local Item = MemStorageService:GetItem("BuildExperienceLaunchData")

    if Item == "" then
        self.cachedResult = false
        return false
    end

    local success, err = pcall(HttpService.JSONDecode, HttpService, Item)

    if success and type(err) == "table" then
        MemStorageService:SetItem("BuildExperienceLaunchData", "")

        self.cachedResult = err.hasBuildMode == true

        if FFlagBuildModeLaunchKeepsWrittenPayload
            and type(err.targetPlaceId) == "number"
            and err.targetPlaceId ~= self.getCurrentPlaceId() then
            self.cachedResult = false
        end

        if self.cachedResult and type(err.teamTestPlaceId) == "number" then
            self.cachedTeamTestPlaceId = err.teamTestPlaceId
        end

        if FFlagBuildExperienceLibrary and self.cachedResult then
            local v1
            local selectedTheme = err.selectedTheme

            if type(selectedTheme) ~= "string" then
                v1 = nil
            else
                local v2 = string.lower(selectedTheme)
                v1 = if v2 == "light" then v2 else if v2 ~= "dark" then nil else v2
            end

            self.cachedSelectedTheme = v1

            if FFlagBuildExperienceLibraryAppTheme then
                local themeName = err.themeName
                self.cachedThemeName = if type(themeName) ~= "string" then
                    nil
                else
                    if themeName == "" then nil else themeName
            end

            if type(err.chatSessionId) == "string"
                and err.chatSessionId ~= ""
                and type(err.chatPlaceId) == "number" then
                self.cachedChatSessionId = err.chatSessionId
                self.cachedChatPlaceId = err.chatPlaceId
            end
        end

        return self.cachedResult
    end

    self.cachedResult = false

    return false
end

function u33.applyViewerTheme(a1) -- Line: 172; upvalues: NotificationService (val)
    a1:hasBuildMode()

    if a1.cachedSelectedTheme ~= nil then
        NotificationService.SelectedTheme = a1.cachedSelectedTheme
    end
end

function u33.setAppThemeName(a1, a2) -- Line: 180; types: a2: string?
    a1.appThemeName = a2
end

function u33.getLaunchSelectedTheme(a1) -- Line: 186
    return a1.cachedSelectedTheme
end

function u33.getLaunchThemeName(a1) -- Line: 190
    return a1.cachedThemeName
end

function u33.getChatSessionId(a1, a2) -- Line: 194; types: a2: number
    a1:hasBuildMode()

    if a1.cachedChatPlaceId == a2 then
        return a1.cachedChatSessionId
    end

    return nil
end

function u33.getTeamTestPlaceId(a1) -- Line: 199
    a1:hasBuildMode()
    return a1.cachedTeamTestPlaceId
end

return u33