// USAGE: dotnet run LuaHost.cs [FILENAME].lua
#:package NLua@1.7.8
new NLua.Lua().DoString(File.ReadAllText(args[0]));