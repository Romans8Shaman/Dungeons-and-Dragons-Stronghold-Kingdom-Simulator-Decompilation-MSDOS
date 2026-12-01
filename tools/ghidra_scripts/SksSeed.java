// @category Stronghold
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.app.cmd.disassemble.DisassembleCommand;
import ghidra.app.cmd.function.CreateFunctionCmd;
import java.io.*; import java.nio.file.*;
public class SksSeed extends GhidraScript {
  public void run() throws Exception {
    int made=0;
    for (String l: Files.readAllLines(Paths.get(getScriptArgs()[0]))) {
      l=l.trim(); if(l.isEmpty()) continue;
      Address a=currentProgram.getAddressFactory().getAddress(l);
      if (a==null) { println("bad "+l); continue; }
      if (getFunctionAt(a)!=null) continue;
      if (getInstructionAt(a)==null) new DisassembleCommand(a,null,true).applyTo(currentProgram,monitor);
      if (getFunctionContaining(a)!=null && !getFunctionContaining(a).getEntryPoint().equals(a)) {
        // inside an existing function body: still create a new function there
      }
      if (new CreateFunctionCmd(a).applyTo(currentProgram,monitor)) made++;
    }
    println("SEEDED "+made);
  }
}
