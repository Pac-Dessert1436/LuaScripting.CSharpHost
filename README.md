# `LuaScripting.CSharpHost` - A .NET Tool for Lua Scripting

## Overview
`LuaScripting.CSharpHost` is a minimalist .NET tool for executing Lua scripts with ultimate simplicity. Built on top of the NLua library, it provides a clean command-line interface to run Lua code quickly and efficiently.

The tool utilizes **just one line of C# code** to create a Lua runtime instance and execute your script:
```csharp
new NLua.Lua().DoFile(args[0]);
```

## Key Features
- **Easy Installation**: Install as a global .NET tool
- **Simple Usage**: Run Lua scripts with a single command
- **Seamless Lua Integration**: Uses the NLua library for robust Lua scripting
- **Cross-Platform**: Runs anywhere .NET 10 is supported

## Prerequisites
- [.NET SDK 10](https://dotnet.microsoft.com/en-us/download/dotnet/10.0) or later

## Installation

Install the tool globally using .NET CLI:

```bash
dotnet tool install --global LuaScripting.CSharpHost
```

## Usage

Run Lua scripts using the `luahost` command:

```bash
luahost path/to/your/script.lua
```

> **Example**: `luahost examples/HelloWorld.lua`

## Example Lua Scripts
- [HelloWorld.lua](./examples/HelloWorld.lua): Prints "Hello world!" to the console
- [FindPrimes.lua](./examples/FindPrimes.lua): Finds all prime numbers up to a specified limit
- [EventQueue.lua](./examples/EventQueue.lua): Simulates an event queue using Lua's metatable feature

## Project Structure

```
LuaScripting.CSharpHost/
├── LuaHost/
│   ├── LuaHost.csproj    # Project configuration
│   └── Program.cs        # Main entry point
├── examples/             # Example Lua scripts
├── LICENSE
└── README.md
```

## How It Works
1. The tool is installed as a .NET global tool
2. The `NLua` library provides the Lua scripting engine
3. The host reads the specified Lua file and executes it using the Lua engine

## Contributing
Contributions are welcome! Feel free to open an issue or submit a pull request.

## Acknowledgements
- [NLua](https://github.com/NLua/NLua) - .NET binding for Lua
- [.NET SDK 10](https://dotnet.microsoft.com/en-us/download/dotnet/10.0) - .NET platform

## License
This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.