import std.stdio;
import std.file;
import std.algorithm;
import std.array;
import core.thread;

import std.compiler;

int main()
{
    writeln("DirScan\n");
    writefln("Compiler: %s v%d.%03d", name, version_major, version_minor);

    string path = "C:\\";

    scan(path);

    writeln("End. Press Enter.");
    readln();
    return 0;
}

void scan(string path)
{
    writeln("-----");
    writeln("PATH: ", path);

    foreach (DirEntry entry; dirEntries(path, SpanMode.shallow))
    {
        try
        {
            writeln(entry.name);
            writeln(".");

            if (entry.isDir)
                scan(entry.name);
        }
        catch (FileException fe) {
            writeln("File Exception: ", fe);
            readln();
            continue;
        }
        catch (Exception e) {
            writeln("Exception: ", e);
            readln();
            continue;
        }
        catch (Throwable t) {
            writeln("Throwable: ", t);
            readln();
            return;
        }
    }
}
