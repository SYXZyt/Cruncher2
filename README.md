# Cruncher2
Cruncher is a tool for packing together multiple files into a single package file. It was primarily designed for me to use in my own game engine.
Cruncher will read a script file, written in a custom language, and produce packages based on the contents of the script.

## Usage
Cruncher is a command line tool. It will search the current working directory for a file named `crunch.txt` and begin to execute it.
Alternatively, you can specify a different directory where it will search for `crunch.txt`.
Note that `crunch.txt` should be case-sensitive. Windows will allow `Crunch.txt` whereas Linux will not, so check your case.

## CrunchScript
CrunchScript is the language which you will use to create packages.
Refer to [the docs](CrunchScript.md) for more information on the language.

## Getting files out
Once you have created a package, you will need to extract the files from it. I used a custom C++ system to extract files, however this is not available publicly.
I am working on a C# library for reading packages, which will be available soon. For now, you will need to write your own extractor.

You can refer to [the docs](CrunchFormat.md) for information on the package format. Bare in mind that the version of the format depends on the version of Cruncher you are using.

## Versioning
There are different versions of Cruncher, with different features and different package formats.
In your script, you will need to use `version` to specify which spec to use.
You can also use `latest` to use the highest version supported by your build of Cruncher.
The interpeter maintains backwards compatibility with older versions of the spec, so you can build older scripts with newer versions of Cruncher, and generate the older format package.

As of `v3.0.0` all patch versions are required to be compatible. Patch versions should only contain new features that do not break compatibility with previous patch versions of the same major and minor version.
Say for example, `v3.0.1` may add a new function, but this function MUST not change how the package is stored. Say `disable_compression(...)`. This does not change the package format, so `v.3.0.0` will still be able to read packages made with `v3.0.1`.
Any version which breaks compatibility must increment the minor version. E.g. `v3.1.0` may change the compression algorithm, and so `v3.0.x` will not be able to read packages made with `v3.1.0`.