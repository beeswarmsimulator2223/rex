-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.mediaRoot
-- Decompile time: 1.77 ms

local CoreGui = game:GetService("CoreGui")

local function getOrCreateFolder(a1, a2) -- Line: 23; types: a1: userdata, a2: string
    local v1 = a1:FindFirstChild(a2)

    if v1 and v1:IsA("Folder") then
        return v1
    end

    local Folder = Instance.new("Folder")
    Folder.Name = a2
    Folder.Parent = a1

    return Folder
end

return function(a1, a2) -- Line: 35; upvalues: CoreGui (val); types: a1: string, a2: userdata?
    local u19, u38
    local v1 = a2 or CoreGui
    local MomentMedia = v1:FindFirstChild("MomentMedia")

    if not MomentMedia or not MomentMedia:IsA("Folder") then
        local Folder = Instance.new("Folder")
        Folder.Name = "MomentMedia"
        Folder.Parent = v1
        u19 = Folder
    else
        u19 = MomentMedia
    end

    local v2 = u19:FindFirstChild(a1)

    if not v2 or not v2:IsA("Folder") then
        local Folder_2 = Instance.new("Folder")
        Folder_2.Name = a1
        Folder_2.Parent = u19
        u38 = Folder_2
    else
        u38 = v2
    end

    return {
        folder = u38,
        dispose = function() -- Line: 40; upvalues: u38 (val), u19 (val)
            u38:Destroy()

            if #u19:GetChildren() == 0 then
                u19:Destroy()
            end
        end,
    }
end