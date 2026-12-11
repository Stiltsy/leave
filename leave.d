import std.stdio;
import std.path;
import std.file;
import std.path;
import std.algorithm.mutation;
import std.algorithm: canFind;

void main(string[] args) {
  if ( args.length == 1 ) {
   writeln("Files need to be parsed in bro. Try again.");
   return;
  }
  args = remove!(SwapStrategy.stable)(args, 0);
  auto curpath = thisExePath();
  string[] blocked;
  byte numfound;
  foreach ( DirEntry name; dirEntries("./", SpanMode.depth)){
    foreach (ref iname; args)
    {
      auto bname = "./" ~ iname;
      if (filenameCmp(bname, name.name) != 0 && blocked.canFind(name) == false) {
          //name.name.remove;
          numfound += 1;
      } else {
        numfound -= 1;
      }

    }
    if (numfound == args.length) {
      name.name.remove;
    }
    numfound = 0;
  }
  //writeln(dirEntries("./", SpanMode shallow));
  writeln(args);
}
