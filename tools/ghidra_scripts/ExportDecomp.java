// @category Stronghold
// Decompile a list of functions (addr-per-line file, or all non-external
// if no list is given). Args: output_dir [addr_list.txt]
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.app.decompiler.DecompileOptions;
import ghidra.program.model.listing.*;
import ghidra.program.model.address.Address;
import ghidra.program.model.symbol.Symbol;
import java.io.*;
import java.util.*;

public class ExportDecomp extends GhidraScript {
  public void run() throws Exception {
    String[] args = getScriptArgs();
    String out = args.length > 0 ? args[0] : "/workspace/stronghold_ks/ghidra_out/code";
    String listPath = args.length > 1 ? args[1] : null;
    new File(out).mkdirs();

    Set<Long> want = null;
    if (listPath != null && !listPath.isEmpty()) {
      want = new HashSet<Long>();
      BufferedReader br = new BufferedReader(new FileReader(listPath));
      String line;
      while ((line = br.readLine()) != null) {
        line = line.trim();
        if (line.isEmpty() || line.startsWith("#")) continue;
        int tab = line.indexOf('\t');
        String tok = tab >= 0 ? line.substring(0, tab) : line;
        if (tok.startsWith("0x") || tok.startsWith("0X")) tok = tok.substring(2);
        want.add(Long.parseLong(tok, 16));
      }
      br.close();
    }

    DecompInterface dec = new DecompInterface();
    DecompileOptions opts = new DecompileOptions();
    dec.setOptions(opts);
    if (!dec.openProgram(currentProgram)) {
      printerr("Decompiler failed to open program: " + dec.getLastMessage());
      return;
    }

    FunctionManager fm = currentProgram.getFunctionManager();
    int n = 0, ok = 0, fail = 0, skip = 0;
    FunctionIterator it = fm.getFunctions(true);
    while (it.hasNext() && !monitor.isCancelled()) {
      Function f = it.next();
      n++;
      if (f.isExternal() || f.isThunk()) { skip++; continue; }
      long va = f.getEntryPoint().getOffset();
      if (want != null && !want.contains(va)) { skip++; continue; }
      monitor.setMessage(String.format("decompile %s @ %08x", f.getName(), va));
      DecompileResults res = dec.decompileFunction(f, 30, monitor);
      File cf = new File(out, String.format("%08x.c", va));
      PrintWriter pw = new PrintWriter(new FileWriter(cf));
      pw.println("/* " + f.getName() + " @ " + f.getEntryPoint()
          + " size=" + f.getBody().getNumAddresses()
          + " cc=" + f.getCallingConventionName()
          + " proto=" + f.getPrototypeString(false, false) + " */");
      if (res != null && res.decompileCompleted() && res.getDecompiledFunction() != null) {
        pw.print(res.getDecompiledFunction().getC());
        ok++;
      } else {
        pw.println("/* DECOMPILE_FAILED: "
            + (res == null ? "null" : res.getErrorMessage()) + " */");
        fail++;
      }
      pw.close();
      if ((ok + fail) % 200 == 0) {
        println("ExportDecomp progress: ok=" + ok + " fail=" + fail);
      }
    }
    dec.dispose();
    PrintWriter rw = new PrintWriter(new FileWriter(out + "/_report.txt"));
    rw.println("ok=" + ok);
    rw.println("fail=" + fail);
    rw.println("skipped=" + skip);
    rw.println("functions_seen=" + n);
    rw.close();
    println("ExportDecomp: ok=" + ok + " fail=" + fail + " skipped=" + skip + " -> " + out);
  }
}
