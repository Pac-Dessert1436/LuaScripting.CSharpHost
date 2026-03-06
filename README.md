# `LuaScripting.CSharpHost` - A Tiny C# Hosting Environment for Lua Scripting

## Overview
`LuaScripting.CSharpHost` is a minimal, lightweight C# environment designed for executing Lua scripts with ease. Leveraging the NLua library and .NET SDK 10's single-file execution feature, it provides a simple way to run Lua code whenever you need it.

## Key Features
- **Minimal Implementation**: Just 2 lines of code in the hosting file
- **Single-File Execution**: Built using .NET SDK 10's single-file deployment
- **Seamless Lua Integration**: Uses the NLua library for easy Lua scripting
- **Cross-Platform**: Runs anywhere .NET 10 is supported

## Prerequisites
- [.NET SDK 10](https://dotnet.microsoft.com/en-us/download/dotnet/10.0) or later
- NLua library version 1.7.8 or later

## Installation & Usage
1. Clone this repository:
   ```bash
   git clone https://github.com/yourusername/LuaScripting.CSharpHost.git
   cd LuaScripting.CSharpHost
   ```

2. Run Lua scripts using the following command:
   ```bash
   dotnet run LuaHost.cs path/to/your/script.lua
   ```

## Example Lua Scripts
- [HelloWorld.lua](./HelloWorld.lua): Prints "Hello world!" to the console
- [FindPrimes.lua](./FindPrimes.lua): Finds all prime numbers up to a specified limit
- [EventQueue.lua](./EventQueue.lua): Simulates an event queue using Lua's metatable feature

## Project Structure
The core of this project is the `LuaHost.cs` file, which contains just 2 lines of code:

```csharp
#:package NLua@1.7.8
new NLua.Lua().DoString(File.ReadAllText(args[0]));
```

- The first line declares the NLua package dependency
- The second line creates a new Lua instance and executes the script file specified as a command-line argument

## How It Works
1. The `.NET SDK 10` single-file execution feature packages everything into a single executable
2. The `NLua` library provides the Lua scripting engine
3. The host reads the specified Lua file and executes it using the Lua engine

## License
This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

## Contributing
Contributions are welcome! Feel free to open an issue or submit a pull request.

## Acknowledgements
- [NLua](https://github.com/NLua/NLua) - .NET binding for Lua
- [.NET SDK 10](https://dotnet.microsoft.com/en-us/download/dotnet/10.0) - For single-file execution feature