-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupPeekSdui.GroupPeekSdui.Fixtures.groupForumsPeekResponseJson
-- Decompile time: 2.83 ms

local function linkAction(a1) -- Line: 19; types: a1: string
    return {
        value = {
            linkAction = {
                actionType = "ACTION_TYPE_LINK",
                actionParams = {url = {bindingPath = a1}, titleKey = {literal = "CommonUI.Features.Label.Groups"}},
            },
        },
    }
end

local function textItem(a1, a2) -- Line: 33; types: a1: string, a2: table
    return {
        identifier = a1,
        inlineComponent = {text = {props = a2, shared = {componentType = "UI_COMPONENT_TYPE_TEXT"}}},
    }
end

local function viewItem(a1, a2) -- Line: 45; types: a1: string, a2: table
    return {
        identifier = a1,
        inlineComponent = {view = {props = a2, shared = {componentType = "UI_COMPONENT_TYPE_VIEW"}}},
    }
end

local function literalList(a1) -- Line: 57; types: a1: table
    return {componentList = {literal = {items = a1}}}
end

local function post(a1, a2, a3, a4, a5)
    -- Line: 61
    -- types: a1: number, a2: string, a3: string?, a4: number, a5: string
    return {
        categoryId = "category-1",
        categoryShortId = "c1",
        categoryName = "General",
        postId = ("post-%*"):format(a1),
        postShortId = ("p%*"):format(a1),
        title = ("Post title %*"):format(a1),
        body = ("Post **body** %*"):format(a1),
        creatorKey = ("User_%*"):format(a2),
        creatorUserId = a2,
        creatorRoleName = a3,
        replyCount = a4,
        postUrl = a5,
    }
end

return {
    pageEntries = {
        {
            pageEntry = {
                robloxComponent = "GroupForumsDiscovery",
                identifier = "groupForumsDiscovery",
                title = "",
                category = "",
            },
            inputData = {
                groupForumsDiscovery = {
                    groupId = "151432314",
                    seeAllUrl = "https://www.roblox.com/communities/151432314#!/forums",
                    posts = {
                        post(1, "7017120594", "Top Panda", 3, "https://www.roblox.com/communities/151432314#!/forums/general-c1/post/hello-world-p1"),
                        (post(2, "42", nil, 0, "https://www.roblox.com/communities/151432314#!/forums/general-c1/post/second-post-p2")),
                    },
                },
            },
        },
    },
    hydrationData = {
        creator = {
            User_7017120594 = {
                creatorType = "User",
                creatorId = "7017120594",
                creatorName = "BuilderSaiyanSage",
                isVerified = true,
            },
            User_42 = {creatorType = "User", creatorId = "42", creatorName = "Poster", isVerified = false},
        },
    },
    templates = {
        ["group-forums-discovery-test"] = {
            robloxComponent = "GroupForumsDiscovery",
            template = {
                view = {
                    props = {
                        tag = {literal = "col gap-medium size-full-0 auto-y"},
                        children = literalList({
                            viewItem(
                                "header",
                                {
                                    tag = {literal = "row align-y-center gap-small size-full-0 auto-y"},
                                    layoutOrder = {literal = 1},
                                    children = literalList({
                                        textItem(
                                            "title",
                                            {
                                                text = {translation = {namespace = "Feature.Groups", key = "Heading.GroupForumsTopPosts", mapKey = "feature-groups-heading-group-forums-top-posts"}},
                                                tag = {literal = "auto-xy text-heading-medium text-align-x-left content-default"},
                                                layoutOrder = {literal = 1},
                                            }
                                        ),
                                        (textItem(
                                            "see_all",
                                            {
                                                text = {translation = {namespace = "Feature.Groups", key = "Action.SeeAll", mapKey = "feature-groups-action-see-all"}},
                                                tag = {literal = "auto-xy text-body-medium text-align-x-right content-emphasis"},
                                                layoutOrder = {literal = 2},
                                                onActivated = linkAction("see_all_url"),
                                            }
                                        )),
                                    }),
                                }
                            ),
                            (viewItem(
                                "posts",
                                {
                                    tag = {literal = "col gap-small size-full-0 auto-y"},
                                    layoutOrder = {literal = 2},
                                    children = {
                                        componentList = {
                                            bindingPath = "posts",
                                            defaultItem = {robloxComponent = "GroupForumPostPreviewItem"},
                                        },
                                    },
                                }
                            )),
                        }),
                    },
                    shared = {componentType = "UI_COMPONENT_TYPE_VIEW"},
                },
            },
        },
        ["group-forum-post-preview-item-test"] = {
            robloxComponent = "GroupForumPostPreviewItem",
            template = {
                groupForumPostPreview = {
                    props = {
                        title = {bindingPath = "title"},
                        body = {bindingPath = "body"},
                        creatorUserId = {bindingPath = "creator_user_id"},
                        creatorDisplayName = {bindingPath = "c.creator_name"},
                        creatorIsVerified = {bindingPath = "c.is_verified"},
                        creatorRoleName = {bindingPath = "creator_role_name"},
                        replyCount = {bindingPath = "reply_count"},
                        onActivated = linkAction("post_url"),
                    },
                    shared = {
                        componentType = "UI_COMPONENT_TYPE_GROUP_FORUM_POST_PREVIEW",
                        data = {
                            {
                                contentType = "HYDRATION_CONTENT_TYPE_CREATOR",
                                alias = "c",
                                idBinding = {inputPath = "creator_key"},
                            },
                        },
                    },
                },
            },
        },
    },
    localizedLiterals = {
        ["feature-groups-heading-group-forums-top-posts"] = "Top Posts",
        ["feature-groups-action-see-all"] = "See All",
    },
}