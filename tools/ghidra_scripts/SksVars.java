// @category Stronghold
// Per-function variable sizes from the decompiler: F <addr> <retsize>; V <name> <size> <type> <isparam>
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.pcode.*;
import java.io.*; import java.util.*;
public class SksVars extends GhidraScript {
  public void run() throws Exception {
    PrintWriter pw=new PrintWriter(new FileWriter(getScriptArgs()[0]));
    DecompInterface dec=new DecompInterface(); dec.openProgram(currentProgram);
    for (Function f: currentProgram.getFunctionManager().getFunctions(true)) {
      if (f.isThunk()) continue;
      DecompileResults r=dec.decompileFunction(f,30,monitor);
      HighFunction hf=r.getHighFunction(); if (hf==null) continue;
      pw.println("F\t"+f.getEntryPoint()+"\t"+hf.getFunctionPrototype().getReturnType().getLength()+"\t"+hf.getFunctionPrototype().getReturnType().getName());
      Iterator<HighSymbol> it=hf.getLocalSymbolMap().getSymbols();
      while (it.hasNext()) { HighSymbol s=it.next();
        pw.println("V\t"+s.getName()+"\t"+s.getSize()+"\t"+s.getDataType().getName()+"\t"+(s.isParameter()?"P":"L"));
      }
      Iterator<HighSymbol> g=hf.getGlobalSymbolMap().getSymbols();
      while (g.hasNext()) { HighSymbol s=g.next();
        pw.println("G\t"+s.getName()+"\t"+s.getSize()+"\t"+s.getDataType().getName());
      }
    }
    pw.close();
  }
}
