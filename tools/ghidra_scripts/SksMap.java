// @category Stronghold
import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;
import java.io.*;
public class SksMap extends GhidraScript {
  public void run() throws Exception {
    PrintWriter pw=new PrintWriter(new FileWriter(getScriptArgs()[0]));
    for (Function f: currentProgram.getFunctionManager().getFunctions(true)) {
      pw.println(f.getEntryPoint()+"\t"+Long.toHexString(f.getEntryPoint().getOffset())+"\t"+f.getBody().getNumAddresses()+"\t"+f.getName()+"\t"+f.getCallingConventionName());
    }
    pw.close();
  }
}
