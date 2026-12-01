// @category Stronghold
// Export defined data + labels (addr, linear, type, size, name) and function signatures.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.io.*;
public class SksData extends GhidraScript {
  public void run() throws Exception {
    PrintWriter pw=new PrintWriter(new FileWriter(getScriptArgs()[0]));
    DataIterator it=currentProgram.getListing().getDefinedData(true);
    while (it.hasNext()) { Data d=it.next();
      Symbol s=getSymbolAt(d.getAddress());
      pw.println("D\t"+d.getAddress()+"\t"+Long.toHexString(d.getAddress().getOffset())+"\t"+d.getDataType().getName()+"\t"+d.getLength()+"\t"+(s==null?"":s.getName()));
    }
    for (Symbol s: currentProgram.getSymbolTable().getAllSymbols(true)) {
      if (s.getSymbolType()==SymbolType.LABEL) pw.println("L\t"+s.getAddress()+"\t"+Long.toHexString(s.getAddress().getOffset())+"\t"+s.getName());
    }
    for (Function f: currentProgram.getFunctionManager().getFunctions(true)) {
      StringBuilder sb=new StringBuilder();
      for (Parameter p: f.getParameters()) sb.append(p.getLength()).append(",");
      pw.println("F\t"+f.getEntryPoint()+"\t"+Long.toHexString(f.getEntryPoint().getOffset())+"\t"+f.getName()+"\t"+f.getReturnType().getLength()+"\t"+sb+"\t"+(f.isThunk()?("THUNK:"+f.getThunkedFunction(false).getEntryPoint()):""));
    }
    pw.close();
  }
}
