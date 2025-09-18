## Build instructions

### 1. Installing required tools 

In order to compile the code, install [Microsoft Visual Studio Build Tools](https://visualstudio.microsoft.com/downloads/?q=build+tools) for both the Windows SDK and the MSVC compiler and linker.

### 2. Build environment setup

Building the codebase can be done in a terminal which is equipped with the ability to call MSVC from command line. 

This is generally done by calling `vcvarsall.bat x64`, which is included in the Microsoft C/C++ Build Tools. If you've installed the build tools, this command prompt may be easily located by searching for `Native` from the Windows Start Menu search.

You can ensure that the MSVC compiler is accessible from your command line by running:

```
cl
```

If everything is set up correctly, you should have output very similar to the following:

```bat
Microsoft (R) C/C++ Optimizing Compiler Version ... for x64
Copyright (C) Microsoft Corporation.  All rights reserved.

usage: cl [ option... ] filename... [ /link linkoption... ]
```

### 3. Building

Within this terminal, run the `build.bat` script:

```
build
```

You should see the following output:

```bat
[debug mode]
[msvc compile]
project_name_main.cpp
```
