-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.BuildLibrary.createBuildLibraryStore
-- Decompile time: 26.22 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Signals = require(BuildExperience.Parent.Signals)
local FFlagBuildExperienceLibraryPolish1204 = require(BuildExperience.Flags.FFlagBuildExperienceLibraryPolish1204)
local u18 = game:DefineFastString("BuildExperienceLibraryImageClasses", "Decal,Texture,ImageLabel,ImageButton")
local u24 = game:DefineFastString("BuildExperienceLibrarySoundClasses", "Sound")
local u30 = game:DefineFastString("BuildExperienceLibraryRoots", "Workspace,ReplicatedStorage,ReplicatedFirst,Lighting,SoundService,StarterGui,StarterPack,StarterPlayer")
local u36 = game:DefineFastString("BuildExperienceLibraryDescriptionAttribute", "SemanticDescription")
local u37 = {
    Decal = "Texture",
    Texture = "Texture",
    ImageLabel = "Image",
    ImageButton = "Image",
    ParticleEmitter = "Texture",
    Beam = "Texture",
    Trail = "Texture",
}
local u38 = {Sound = "SoundId", AudioPlayer = "Asset"}
local u39 = {Model = 1, Image = 2, Sound = 3}
local u40 = {["6372755229"] = true}

local function isSystemMedia(a1) -- Line: 59; upvalues: u40 (val); types: a1: string
    if string.sub(a1, 1, 11) == "rbxasset://" then
        return true
    end

    local v1 = string.match(a1, "^rbxassetid://(%d+)$")
        or string.match(a1, "[?&][iI][dD]=(%d+)")
    local v2 = false

    if v1 ~= nil then
        v2 = u40[v1] == true
    end

    return v2
end

local function parseList(a1) -- Line: 67; types: a1: string
    local v1
    local v2 = {}

    for i in string.gmatch(a1, "[^,]+") do
        v1 = string.match(i, "^%s*(.-)%s*$")

        if v1 ~= "" and not table.find(v2, v1) then
            table.insert(v2, v1)
        end
    end

    return v2
end

return function(a1)
    -- Line: 78
    -- upvalues: parseList (val), u18 (val), u24 (val), u30 (val), Signals (val), u37 (val), u38 (val)
    -- upvalues: FFlagBuildExperienceLibraryPolish1204 (val), u40 (val), u36 (val), u39 (val)
    local _game = a1

    if not _game then
        _game = game
    end

    local u5 = parseList(u18)
    local u8 = parseList(u24)
    local u11 = parseList(u30)
    local u15, u16 = Signals.createSignal({})
    local u20 = setmetatable(
        {},
        {__mode = "k"}
    )
    local u21 = 0
    local u22 = nil

    local function getId(a1) -- Line: 87; upvalues: u20 (val), u21 (ref); types: a1: userdata
        if u20[a1] == nil then
            u21 = u21 + 1
            u20[a1] = (("Instance:%*"):format(u21))
        end

        return u20[a1]
    end

    local u24_2 = {}

    local function sameItems(a1, a2) -- Line: 98; types: a1: table, a2: table
        local v1

        if #a1 ~= #a2 then
            return false
        end

        local v2 = nil
        local v3 = nil

        for i, j in a2, v2, v3 do
            v1 = a1[i]

            for k, n in j do
                if v1[k] ~= n then
                    return false
                end
            end

            for m in v1 do
                if j[m] == nil then
                    return false
                end
            end
        end

        return true
    end

    return {
        refresh = function()
            -- Line: 118
            -- upvalues: u22 (ref), u20 (val), u21 (ref), u11 (val), _game (val), u5 (val), u37 (upval), u8 (val)
            -- upvalues: u38 (upval), FFlagBuildExperienceLibraryPolish1204 (upval), u40 (upval), u36 (upval)
            -- upvalues: u39 (upval), sameItems (val), u15 (val), u24_2 (ref), u16 (val)
            local Attribute, Children, ClassName, err, parentFolderId, success, v1, v2, v3, v4, v5, v6, v7, v8, v9
            local u299 = {}
            local u1 = {}
            u22 = nil

            function parentFolderId(a1, a2, a3, a4)
                -- Line: 122
                -- upvalues: u20 (upval), u21 (upval), u1 (val), u299 (val), parentFolderId (val)
                -- types: a1: userdata, a2: userdata, a3: string, a4: string
                local v1
                local Parent = a1.Parent

                while Parent ~= nil do
                    if Parent == a2 then
                        break
                    end

                    if Parent.ClassName == "Folder" then
                        if u20[Parent] == nil then
                            u21 = u21 + 1
                            u20[Parent] = (("Instance:%*"):format(u21))
                        end

                        v1 = ("%*:%*"):format(u20[Parent], a4)

                        if not u1[v1] then
                            u1[v1] = true
                            table.insert(
                                u299,
                                {
                                    className = "Folder",
                                    id = v1,
                                    instance = Parent,
                                    displayName = Parent.Name,
                                    path = Parent:GetFullName(),
                                    kind = a4,
                                    folderId = parentFolderId(Parent, a2, a3, a4),
                                    rootName = a3,
                                }
                            )
                        end

                        return v1
                    end

                    Parent = Parent.Parent
                end

                return nil
            end

            local v10 = nil
            local v11 = nil

            for i, j in u11, v10, v11 do
                success, err = pcall(function() -- Line: 152; upvalues: _game (upval), j (val)
                    return _game:GetService(j)
                end)

                if success and err ~= nil then
                    if j == "Workspace" then
                        u22 = err
                    end

                    Children = err:GetChildren()
                    v1 = 1

                    while v1 <= #Children do
                        v2 = Children[v1]
                        v1 = v1 + 1
                        ClassName = v2.ClassName

                        if ClassName ~= "Model" then
                            for k, n in v2:GetChildren() do
                                table.insert(Children, n)
                            end
                        end

                        v3 = if not table.find(u5, ClassName) then nil else u37[ClassName]
                        v4 = if not table.find(u8, ClassName) then nil else u38[ClassName]

                        if ClassName == "Model" then
                            v5 = "Model"
                            v6 = if v3 == nil then nil else v2[v3]

                            if v6 ~= "" then
                                if not FFlagBuildExperienceLibraryPolish1204 or v6 == nil then
                                    Attribute = v2:GetAttribute(u36)
                                    v9 = {}

                                    if u20[v2] == nil then
                                        u21 = u21 + 1
                                        u20[v2] = (("Instance:%*"):format(u21))
                                    end

                                    v9.id = u20[v2]
                                    v9.instance = v2
                                    v9.displayName = v2.Name
                                    v9.path = v2:GetFullName()
                                    v9.className = ClassName
                                    v9.kind = v5
                                    v9.folderId = parentFolderId(v2, err, j, v5)
                                    v9.rootName = j
                                    v9.description = if type(Attribute) ~= "string" then
                                        nil
                                    else
                                        if Attribute == "" then nil else Attribute
                                    v9.image = if v5 ~= "Image" then nil else v6
                                    v9.soundId = if v5 ~= "Sound" then nil else v6
                                    v9.model = if v5 ~= "Model" then nil else v2

                                    table.insert(u299, v9)
                                else
                                    if string.sub(v6, 1, 11) ~= "rbxasset://" then
                                        v8 = string.match(v6, "^rbxassetid://(%d+)$")
                                            or string.match(v6, "[?&][iI][dD]=(%d+)")
                                        v7 = false

                                        if v8 ~= nil then
                                            v7 = u40[v8] == true
                                        end
                                    else
                                        v7 = true
                                    end

                                    if not v7 then
                                        Attribute = v2:GetAttribute(u36)
                                        v9 = {}

                                        if u20[v2] == nil then
                                            u21 = u21 + 1
                                            u20[v2] = (("Instance:%*"):format(u21))
                                        end

                                        v9.id = u20[v2]
                                        v9.instance = v2
                                        v9.displayName = v2.Name
                                        v9.path = v2:GetFullName()
                                        v9.className = ClassName
                                        v9.kind = v5
                                        v9.folderId = parentFolderId(v2, err, j, v5)
                                        v9.rootName = j
                                        v9.description = if type(Attribute) ~= "string" then
                                            nil
                                        else
                                            if Attribute == "" then nil else Attribute
                                        v9.image = if v5 ~= "Image" then nil else v6
                                        v9.soundId = if v5 ~= "Sound" then nil else v6
                                        v9.model = if v5 ~= "Model" then nil else v2

                                        table.insert(u299, v9)
                                    end
                                end
                            end
                        elseif v4 ~= nil then
                            v5 = "Sound"
                            v3 = v4
                            v6 = if v3 == nil then nil else v2[v3]

                            if v6 ~= "" then
                                if not FFlagBuildExperienceLibraryPolish1204 or v6 == nil then
                                    Attribute = v2:GetAttribute(u36)
                                    v9 = {}

                                    if u20[v2] == nil then
                                        u21 = u21 + 1
                                        u20[v2] = (("Instance:%*"):format(u21))
                                    end

                                    v9.id = u20[v2]
                                    v9.instance = v2
                                    v9.displayName = v2.Name
                                    v9.path = v2:GetFullName()
                                    v9.className = ClassName
                                    v9.kind = v5
                                    v9.folderId = parentFolderId(v2, err, j, v5)
                                    v9.rootName = j
                                    v9.description = if type(Attribute) ~= "string" then
                                        nil
                                    else
                                        if Attribute == "" then nil else Attribute
                                    v9.image = if v5 ~= "Image" then nil else v6
                                    v9.soundId = if v5 ~= "Sound" then nil else v6
                                    v9.model = if v5 ~= "Model" then nil else v2

                                    table.insert(u299, v9)
                                else
                                    if string.sub(v6, 1, 11) ~= "rbxasset://" then
                                        v8 = string.match(v6, "^rbxassetid://(%d+)$")
                                            or string.match(v6, "[?&][iI][dD]=(%d+)")
                                        v7 = false

                                        if v8 ~= nil then
                                            v7 = u40[v8] == true
                                        end
                                    else
                                        v7 = true
                                    end

                                    if not v7 then
                                        Attribute = v2:GetAttribute(u36)
                                        v9 = {}

                                        if u20[v2] == nil then
                                            u21 = u21 + 1
                                            u20[v2] = (("Instance:%*"):format(u21))
                                        end

                                        v9.id = u20[v2]
                                        v9.instance = v2
                                        v9.displayName = v2.Name
                                        v9.path = v2:GetFullName()
                                        v9.className = ClassName
                                        v9.kind = v5
                                        v9.folderId = parentFolderId(v2, err, j, v5)
                                        v9.rootName = j
                                        v9.description = if type(Attribute) ~= "string" then
                                            nil
                                        else
                                            if Attribute == "" then nil else Attribute
                                        v9.image = if v5 ~= "Image" then nil else v6
                                        v9.soundId = if v5 ~= "Sound" then nil else v6
                                        v9.model = if v5 ~= "Model" then nil else v2

                                        table.insert(u299, v9)
                                    end
                                end
                            end
                        elseif v3 ~= nil then
                            v5 = "Image"
                            v6 = if v3 == nil then nil else v2[v3]

                            if v6 ~= "" then
                                if not FFlagBuildExperienceLibraryPolish1204 or v6 == nil then
                                    Attribute = v2:GetAttribute(u36)
                                    v9 = {}

                                    if u20[v2] == nil then
                                        u21 = u21 + 1
                                        u20[v2] = (("Instance:%*"):format(u21))
                                    end

                                    v9.id = u20[v2]
                                    v9.instance = v2
                                    v9.displayName = v2.Name
                                    v9.path = v2:GetFullName()
                                    v9.className = ClassName
                                    v9.kind = v5
                                    v9.folderId = parentFolderId(v2, err, j, v5)
                                    v9.rootName = j
                                    v9.description = if type(Attribute) ~= "string" then
                                        nil
                                    else
                                        if Attribute == "" then nil else Attribute
                                    v9.image = if v5 ~= "Image" then nil else v6
                                    v9.soundId = if v5 ~= "Sound" then nil else v6
                                    v9.model = if v5 ~= "Model" then nil else v2

                                    table.insert(u299, v9)
                                else
                                    if string.sub(v6, 1, 11) ~= "rbxasset://" then
                                        v8 = string.match(v6, "^rbxassetid://(%d+)$")
                                            or string.match(v6, "[?&][iI][dD]=(%d+)")
                                        v7 = false

                                        if v8 ~= nil then
                                            v7 = u40[v8] == true
                                        end
                                    else
                                        v7 = true
                                    end

                                    if not v7 then
                                        Attribute = v2:GetAttribute(u36)
                                        v9 = {}

                                        if u20[v2] == nil then
                                            u21 = u21 + 1
                                            u20[v2] = (("Instance:%*"):format(u21))
                                        end

                                        v9.id = u20[v2]
                                        v9.instance = v2
                                        v9.displayName = v2.Name
                                        v9.path = v2:GetFullName()
                                        v9.className = ClassName
                                        v9.kind = v5
                                        v9.folderId = parentFolderId(v2, err, j, v5)
                                        v9.rootName = j
                                        v9.description = if type(Attribute) ~= "string" then
                                            nil
                                        else
                                            if Attribute == "" then nil else Attribute
                                        v9.image = if v5 ~= "Image" then nil else v6
                                        v9.soundId = if v5 ~= "Sound" then nil else v6
                                        v9.model = if v5 ~= "Model" then nil else v2

                                        table.insert(u299, v9)
                                    end
                                end
                            end
                        end
                    end
                end
            end

            local u14 = {}

            for m, i5 in u299 do
                u14[i5] = (string.lower(i5.displayName))
            end

            table.sort(
                u299,
                function(a1, a2) -- Line: 213; upvalues: u39 (upval), u14 (val)
                    if a1.kind ~= a2.kind then
                        return u39[a1.kind] < u39[a2.kind]
                    end

                    local v1 = u14[a1]
                    local v2 = u14[a2]

                    if v1 ~= v2 then
                        return v1 < v2
                    end

                    if a1.path ~= a2.path then
                        return a1.path < a2.path
                    end

                    return a1.id < a2.id
                end
            )

            if sameItems(u15(false), u299) then
                return
            end

            u24_2 = {}

            for i6, i7 in u299 do
                u24_2[i7.id] = i7
            end

            u16(u299)
        end,
        getItems = u15,
        getItem = function(a1, a2) -- Line: 236; upvalues: u15 (val), u24_2 (ref); types: a2: string
            u15(a1)
            return u24_2[a2]
        end,
        resolveWorldItem = function(a1) -- Line: 241; upvalues: u20 (val), u24_2 (ref), u22 (ref); types: a1: userdata
            local v1, v2
            local Parent = a1

            while Parent ~= nil do
                v1 = u20[Parent]
                v2 = if v1 == nil then nil else u24_2[v1]

                if v2 ~= nil and v2.model == Parent then
                    if u22 ~= nil and Parent:IsDescendantOf(u22) then
                        return v2
                    end

                    return nil
                end

                Parent = Parent.Parent
            end

            return nil
        end,
    }
end