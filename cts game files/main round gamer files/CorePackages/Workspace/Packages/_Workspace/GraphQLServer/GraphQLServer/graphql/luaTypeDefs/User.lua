-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.luaTypeDefs.User
-- Decompile time: 0.17 ms

return "  interface User {\n    id: ID!\n    displayName: String!\n  }\n\n  type Player implements User {\n    id: ID!\n    displayName: String!\n    avatarHeadshot: String!\n  }\n\n  type Query {\n    me: User!\n    user(id: ID!): User!\n  }\n"