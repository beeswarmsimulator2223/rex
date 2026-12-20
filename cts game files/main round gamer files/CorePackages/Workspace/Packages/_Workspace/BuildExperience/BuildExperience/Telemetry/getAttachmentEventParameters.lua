-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.getAttachmentEventParameters
-- Decompile time: 7.57 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
require(BuildExperience.Chat.chatTypes)

local pastedTextAttachment = require(BuildExperience.Chat.pastedTextAttachment)
local pickedTextFileAttachment = require(BuildExperience.Chat.pickedTextFileAttachment)
local getImageAttachmentKind = require(BuildExperience.Chat.getImageAttachmentKind)
local getResourceAttachmentKind = require(BuildExperience.Chat.getResourceAttachmentKind)
local isUnknownMimeType = require(BuildExperience.FilePicker.isUnknownMimeType)
local getUtf16Length = require(BuildExperience.utils.getUtf16Length)
local u226 = table.freeze({
    "txt",
    "text",
    "md",
    "markdown",
    "mdx",
    "rst",
    "adoc",
    "org",
    "tex",
    "log",
    "rtf",
    "pdf",
    "doc",
    "docx",
    "odt",
    "pages",
    "csv",
    "tsv",
    "xls",
    "xlsx",
    "ods",
    "numbers",
    "ppt",
    "pptx",
    "odp",
    "key",
    "json",
    "jsonc",
    "json5",
    "ndjson",
    "jsonl",
    "yaml",
    "yml",
    "toml",
    "ini",
    "cfg",
    "conf",
    "config",
    "env",
    "properties",
    "plist",
    "xml",
    "xsd",
    "xsl",
    "proto",
    "graphql",
    "gql",
    "sql",
    "lock",
    "html",
    "htm",
    "xhtml",
    "css",
    "scss",
    "sass",
    "less",
    "styl",
    "vue",
    "svelte",
    "astro",
    "lua",
    "luau",
    "ts",
    "tsx",
    "mts",
    "cts",
    "js",
    "jsx",
    "mjs",
    "cjs",
    "py",
    "pyi",
    "ipynb",
    "rb",
    "go",
    "rs",
    "java",
    "kt",
    "kts",
    "scala",
    "groovy",
    "gradle",
    "swift",
    "m",
    "mm",
    "c",
    "h",
    "cc",
    "cpp",
    "cxx",
    "hh",
    "hpp",
    "hxx",
    "inl",
    "cs",
    "fs",
    "vb",
    "php",
    "pl",
    "pm",
    "r",
    "jl",
    "dart",
    "ex",
    "exs",
    "erl",
    "hrl",
    "hs",
    "ml",
    "mli",
    "clj",
    "cljs",
    "edn",
    "lisp",
    "el",
    "scm",
    "rkt",
    "zig",
    "nim",
    "v",
    "sv",
    "vhd",
    "asm",
    "s",
    "wat",
    "glsl",
    "hlsl",
    "shader",
    "sh",
    "bash",
    "zsh",
    "fish",
    "ps1",
    "psm1",
    "bat",
    "cmd",
    "vim",
    "cmake",
    "mk",
    "make",
    "dockerfile",
    "tf",
    "hcl",
    "nix",
    "bzl",
    "patch",
    "diff",
    "rbxm",
    "rbxmx",
    "rbxl",
    "rbxlx",
    "png",
    "jpg",
    "jpeg",
    "jfif",
    "webp",
    "gif",
    "bmp",
    "tga",
    "tif",
    "tiff",
    "heic",
    "heif",
    "avif",
    "ico",
    "svg",
    "psd",
    "mp3",
    "wav",
    "ogg",
    "flac",
    "m4a",
    "aac",
    "mp4",
    "mov",
    "m4v",
    "webm",
    "avi",
    "mkv",
    "fbx",
    "obj",
    "gltf",
    "glb",
    "stl",
    "blend",
    "zip",
    "gz",
    "tgz",
    "tar",
    "rar",
    "7z",
})

local function getExtension(a1) -- Line: 231; upvalues: u226 (val); types: a1: string
    local v1 = string.match(a1, "%.(%w+)$")

    if v1 == nil then
        return nil
    end

    v1 = string.lower(v1)

    if table.find(u226, v1) then
        return v1
    end

    return nil
end

local function forPickedFile(a1) -- Line: 273; upvalues: isUnknownMimeType (val), u226 (val); types: a1: userdata
    local v1
    local MimeType = a1:GetMimeType()
    local v2 = {mimeType = if not isUnknownMimeType(MimeType) then MimeType else nil}
    local v3 = string.match(a1:GetName(), "%.(%w+)$")

    if v3 ~= nil then
        v3 = string.lower(v3)
        v1 = if not table.find(u226, v3) then nil else v3
    else
        v1 = nil
    end

    v2.extension = v1

    return v2
end

return {
    forImage = function(a1) -- Line: 240; upvalues: getImageAttachmentKind (val)
        local v1 = {kind = getImageAttachmentKind(a1)}
        local id = a1.id or a1.attachmentId
        v1.attachmentId = id

        return v1
    end,
    forResource = function(a1)
        -- Line: 244
        -- upvalues: getResourceAttachmentKind (val), pastedTextAttachment (val), getUtf16Length (val)
        -- upvalues: pickedTextFileAttachment (val), u226 (val)
        local v1
        local v2 = getResourceAttachmentKind(a1)

        if a1.type == "resource_link" then
            return {kind = v2, mimeType = a1.mimeType}
        end

        local v3 = pastedTextAttachment.getPastedText(a1)

        if v3 ~= nil then
            return {
                kind = v2,
                attachmentId = pastedTextAttachment.getId(a1),
                mimeType = a1.resource.mimeType,
                sizeUtf16 = tostring((getUtf16Length(v3))),
            }
        end

        local v4 = pickedTextFileAttachment.getFileName(a1)

        if v4 == nil then
            return {kind = v2, mimeType = a1.resource.mimeType}
        end

        local v5 = {kind = v2, attachmentId = pickedTextFileAttachment.getId(a1)}
        local v6 = string.match(v4, "%.(%w+)$")

        if v6 ~= nil then
            v6 = string.lower(v6)
            v1 = if not table.find(u226, v6) then nil else v6
        else
            v1 = nil
        end

        v5.extension = v1
        v5.mimeType = a1.resource.mimeType

        return v5
    end,
    forPickedFile = forPickedFile,
    withPickedFile = function(a1, a2) -- Line: 283; upvalues: forPickedFile (val); types: a1: table, a2: userdata
        local v1 = table.clone(a1)

        for i, j in forPickedFile(a2) do
            if v1[i] == nil then
                v1[i] = j
            end
        end

        return v1
    end,
    forPrompt = function(a1)
        -- Line: 294
        -- upvalues: getImageAttachmentKind (val), getResourceAttachmentKind (val)
        -- types: a1: table
        local v1
        local v2 = {}
        local images = a1.images or {}
        local resourceAttachments = a1.resourceAttachments or {}

        for i, j in images do
            v1 = getImageAttachmentKind(j)
            v2[v1] = (v2[v1] or 0) + 1
        end

        for k, n in resourceAttachments do
            v1 = getResourceAttachmentKind(n)
            v2[v1] = (v2[v1] or 0) + 1
        end

        return {
            captureCount = tostring(v2.Capture or 0),
            photoCount = tostring(v2.Photo or 0),
            fileCount = tostring(v2.File or 0),
            pastedTextCount = tostring(v2.PastedText or 0),
            attachmentCount = tostring(#images + #resourceAttachments),
        }
    end,
}